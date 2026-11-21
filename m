From: "daiaji" <daiaji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/system-environment: literal '@' in environment.sessionVariables is dropped by pam_env
Date: Sat, 21 Nov 2026 01:12:02 +0000
Message-ID: <591113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591113
X-GitHub-Login: daiaji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)
- Stable (26.05)

Both are affected; the generator code is identical in both branches (verified in the store for `nixos-unstable` 26.11 and `nixos-26.05`).

### Describe the bug

Values of `environment.sessionVariables` are emitted verbatim into `/etc/pam/environment` (pam_env syntax). pam_env requires `$` and `@` to be backslash-escaped or wrapped in `{}`; a bare `@` makes it log a warning and **ignore the whole variable for PAM sessions** (display-manager login, sshd, su/sudo, `systemd --user` and everything they spawn).

Minimal repro:
```nix
environment.sessionVariables.XMODIFIERS = "@im=fcitx";
```
`/etc/pam/environment` then contains:
```
XMODIFIERS   DEFAULT="@im=fcitx"
```
The shell copy (`environment.variables` → `/etc/set-environment`) is fine; only the PAM copy is dropped. So the variable is set in shells but missing from processes whose environment comes only from PAM.

### Steps to reproduce

1. Add `environment.sessionVariables.XMODIFIERS = "@im=fcitx";` to `configuration.nix`.
2. `nixos-rebuild switch`.
3. Log in (or run `sudo true`), then:
   - `journalctl -b | grep pam_env`
   - `grep XMODIFIERS /etc/pam/environment`

### Expected behaviour

Either

- `@im=fcitx` is handed to pam_env as a literal (e.g. `\@im=fcitx`) so the variable reaches every PAM session, or
- the limitation is documented on `environment.sessionVariables` (currently only the `"` restriction is mentioned in the option description).

### Screenshots

n/a

### Relevant log output
```console
$ journalctl -b -q -o short | grep pam_env
systemd[1045]: pam_env(systemd-user:session): Expandable variables must be wrapped in {} <@im=fcitx> - ignoring
sddm-helper[1471]: pam_env(sddm-autologin:session): Expandable variables must be wrapped in {} <@im=fcitx> - ignoring
```
The same line appears for any other PAM stack that reads `/etc/pam/environment` (sudo, sshd, …) once such a session is opened.

### Additional context

**Root cause.** `nixos/modules/config/system-environment.nix` only rewrites the two exact strings `$HOME`/`$USER`:
```nix
replaceEnvVars = lib.replaceStrings [ "$HOME" "$USER" ] [ "@{HOME}" "@{PAM_USER}" ];

pamVariable =
  n: v: ''${n}   DEFAULT="${lib.concatStringsSep ":" (map replaceEnvVars (lib.toList v))}"'';
```
Everything else is emitted raw. pam_env.conf(5):

> Both the $ and @ characters can be backslash escaped to be used as literal values

The same option value is also mirrored into `environment.variables` → `/etc/set-environment` (`export NAME="..."`), and in POSIX shell double quotes a backslash before `@` is **not** an escape character — it is kept literally. So there is no single value that is correct for both consumers: pam_env needs `\@im=fcitx`, the shell needs `@im=fcitx`.

**Suggested fix.** Escape the two characters pam_env reserves (`$` and `@`) when they are not followed by `{` — in the PAM copy only, inside `pamVariable`, so `/etc/set-environment` keeps the unescaped value:

- `@im=fcitx` → `\@im=fcitx`
- `someone@example.org` → `someone\@example.org`
- `5$` → `5\$`
- `@{PAM_ITEM}` / `${VAR}` stay untouched

Ordering matters: keep the existing `$HOME`/`$USER` → `@{HOME}`/`@{PAM_USER}` mapping first, then escape the remaining bare `$`/`@`.

Trade-off to state in review: a bare `$NAME` is currently *dropped* from PAM sessions; after escaping it becomes the literal string `$NAME` in PAM, while the shell copy still expands it. Translating `$NAME` → `${NAME}` instead is unreliable here because pam_env expands in file order (e.g. the generated `PATH` line references `${XDG_STATE_HOME}` before `XDG_STATE_HOME` is defined — see #260764). Escaping is still strictly better than dropping the whole variable, and users who want expansion in PAM can write `${NAME}` explicitly, which already works.

The escape must be applied to the generated PAM text, not to the option value, otherwise the shell copy gets `\@im=fcitx` (POSIX shell double quotes do not treat `\@` as an escape) and `\$NAME` would collapse back to `$NAME` on the shell side. The transformation should also be idempotent for values that already contain `\$`/`\@`.

A regression test can live next to the existing `nixos/tests/pam/pam-file-contents.nix` (a VM test that already inspects `/etc/pam/*` contents): set `environment.sessionVariables` with `XMODIFIERS = "@im=fcitx"` and `PRICE = "$5"`, assert `/etc/pam/environment` contains `\@im=fcitx` and `\$5`, and that `environment.variables` still holds the raw values.

Alternatively, keep the generator as-is and document on `environment.sessionVariables` that `$`/`@` cannot appear in values (currently only the `"` restriction is documented).

**Workaround.** Split the value, because the two consumers need different literals:
```nix
environment.sessionVariables.XMODIFIERS = "\\@im=fcitx";      # pam_env unescapes to @im=fcitx
environment.variables.XMODIFIERS = lib.mkForce "@im=fcitx";   # shell literal
```
Verified to produce `XMODIFIERS   DEFAULT="\@im=fcitx"` in `/etc/pam/environment` and `@im=fcitx` in `environment.variables`, but it is unintuitive and easy to break when editing only one of the two lines.

**Prior reports / relationship to existing issues.** This is a follow-up, not a duplicate of an open issue:

- #69316 was the same class of problem triggered by `$HOME`; fixed by #70137 (2019-10-02), but **only** for the two exact strings `$HOME`/`$USER`.
- In the review of #70137 the general case was explicitly left open: "it would be good if somehow, all environment variables $SOMETHING got substituted in the PAM format. TBH, we should be using environment.d for all of these things." (https://github.com/NixOS/nixpkgs/pull/70137#pullrequestreview-295366323)
- #260764 (merged) shows this same generator is known-fragile: `environment.profiles` with `${XDG_STATE_HOME:-...}` broke the PAM copy because pam_env does not support that parameter expansion.
- #265890 (open, about renaming `environment.variables`) quotes the same warning but does not address literal `@`.
- I could not find any other report of the concrete literal-`@` case: GitHub-wide search for `"Expandable variables must be wrapped in {}"` returns only the issues above plus unrelated projects (`$PATH`, `$(tty)`); NixOS Discourse has no post matching `XMODIFIERS pam_env` or `"@im=fcitx"` (the single warning-related post there is `$(tty)` again).

**Values likely hit in the wild:** `XMODIFIERS=@im=fcitx` / `@im=ibus`, `EMAIL`/`MAIL`/`GIT_AUTHOR_EMAIL=user@host`, `PS1` containing `user@host`.

### System metadata

`nix-info` could not be run on this host (package not available offline), so the equivalent fields were collected manually:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.4-zen2, NixOS, 26.05.20261116.f684076 (Yarara), 26.05.20261116.f684076`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs (stable, 26.05): `/nix/store/fx88pywm2sgaxnhzkr4j08jzgclj8qgy-1d7gcx83cpb9mvsglqpz358cz20dpwav-source`
 - nixpkgs (unstable, 26.11): `/nix/store/02h6ym8j8qvxpjps56n9gx4gxqpg26a0-source`
```
### Notify maintainers

`nixos/modules/config/system-environment.nix` has no `meta.maintainers`, so nothing to ping here.

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a duplicate of an existing issue. (It is a follow-up to closed #69316/#70137; see "Prior reports" above.)
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Automation disclosure

Per the automation/AI policy: this report was drafted with the help of an LLM-based assistant (opencode, model `deepseek-v4.1-flash-free`). A human submitter reviewed it and independently verified the reproduction, the generated `/etc/pam/environment` content, the journal output, and the workaround on nixos-26.05 before submission.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/591113
