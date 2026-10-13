From: "jozefRudy" <jozefRudy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stdenv-darwin: exported PATH_LOCALE breaks wide-char output (emoji dropped) in nix-built curses/TUI apps
Date: Tue, 13 Oct 2026 11:32:57 +0000
Message-ID: <573567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573567
X-GitHub-Login: jozefRudy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

`stdenv` on `aarch64-darwin` exports `PATH_LOCALE`:

- `pkgs/stdenv/darwin/default.nix:125`
- `pkgs/stdenv/darwin/default.nix:983`
```nix
export PATH_LOCALE=${prevStage.darwin.locale}/share/locale
```
macOS libc's `setlocale()` honours `PATH_LOCALE` as the locale **definition** directory (inherited from BSD). The Nix `locale` package only ships gettext message catalogs (`<lang>/LC_MESSAGES/*.mo`), not Apple locale definitions (`LC_CTYPE`, ...). So a process with `PATH_LOCALE` pointing there cannot establish a multibyte `LC_CTYPE`: `MB_CUR_MAX` collapses and wide characters cannot be encoded. ncurses then writes a blank instead of the glyph.

Effect: any curses/TUI app built with nix (calcure, weechat, ...) silently loses every emoji/wide character when launched from `nix-shell` / `nix develop` / devenv, because stdenv put `PATH_LOCALE` in the shell env.

## Reproduction

Run inside a nix shell (stdenv setup has exported `PATH_LOCALE`). Tested with `nixpkgs#python3`.
```python
# moon_repro.py
import pty, os, fcntl, termios, struct, select, sys
CODE = 'import curses,time;time.sleep(0.4)\ncurses.wrapper(lambda s: (s.addstr(0,0,"X\U0001F311X"), s.refresh()))'
def run(env):
    pid, fd = pty.fork()
    if pid == 0:
        os.execvpe(sys.executable, [sys.executable, "-c", CODE], env)
    fcntl.ioctl(fd, termios.TIOCSWINSZ, struct.pack("HHHH", 24, 100, 0, 0))
    out = b""
    while True:
        r, _, _ = select.select([fd], [], [], 2)
        if not r: break
        try: d = os.read(fd, 4096)
        except OSError: break
        if not d: break
        out += d
    os.waitpid(pid, 0)
    return b"\xf0\x9f\x8c\x91" in out
e = dict(os.environ); e["LANG"] = "en_US.UTF-8"; e["TERM"] = "xterm-256color"
print("with PATH_LOCALE    :", "emoji OK" if run(dict(e)) else "emoji DROPPED")
e2 = dict(e); e2.pop("PATH_LOCALE", None)
print("without PATH_LOCALE :", "emoji OK" if run(e2) else "emoji DROPPED")
```
Output:
```
with PATH_LOCALE    : emoji DROPPED
without PATH_LOCALE : emoji OK
```
The same result holds with any process, no app needed:

| env | result |
|-----|--------|
| `PATH_LOCALE=<nix .../locale-118/share/locale>` | emoji dropped |
| unset `PATH_LOCALE` | emoji OK |
| `LOCPATH=<nix .../locale-118/share/locale>` | emoji OK (macOS ignores `LOCPATH`) |
| `PATH_LOCALE=/usr/share/locale` | emoji OK |

## Cause

`PATH_LOCALE` is a gettext/catalog hint, but on macOS the same variable is also the libc locale-definition search path. Pointing it at a gettext-only tree makes `setlocale(LC_ALL, "en_US.UTF-8")` fail to load a `LC_CTYPE`, so wide-char encoding is disabled for the whole process.

## Proposed fix

On darwin, do not export `PATH_LOCALE`:
- Remove the two exports in `pkgs/stdenv/darwin/default.nix`, or
- Only export it for build phases that actually need gettext catalog lookup, not into interactive `mkShell`/`nix develop` environments.

Note: `pkgs/stdenv/freebsd/default.nix` also sets `PATH_LOCALE`, which is correct there because FreeBSD libc uses it as the real locale directory. macOS inherits the variable name but the Nix directory is not a valid macOS locale store.

## Environment

- aarch64-darwin, macOS 26.6.2 (25G83)
- nixpkgs 26.05pre-git; same export present on current `master` (`pkgs/stdenv/darwin/default.nix:125`, `:983`)
- Reproduced with `nixpkgs#python3` and with the nixpkgs `calcure` package (curses TUI)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/573567
