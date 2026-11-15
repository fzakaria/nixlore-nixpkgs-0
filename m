From: "zah" <zah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bash: disable NLS on Darwin
Date: Sun, 15 Nov 2026 23:25:56 +0000
Message-ID: <588798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588798
X-GitHub-Login: zah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Darwin, bash's bundled libintl implements `setlocale()` by asking CoreFoundation for the user's preferred languages (`CFLocaleCopyPreferredLanguages`) whenever the locale is reset to the default. Bash resets the locale inside forked subshells, for example when a temporary assignment such as `x="$(LC_ALL=C sort …)"` is undone. CoreFoundation is not safe to use after `fork()` without an `exec()`, so these children intermittently die with SIGSEGV. Fixes #570561.

macOS crash reports for the stdenv `bash-5.3p9` (aarch64-darwin, macOS 26.5.1) show this stack, with "crashed on child side of fork pre-exec":

```
_os_log_preferences_refresh            libsystem_trace
CFPreferencesCopyAppValue…             CoreFoundation
CFLocaleCopyPreferredLanguages         CoreFoundation
libintl_setlocale                      bash
reset_locale_vars / set_locale_var / sv_locale
dispose_temporary_env / dispose_used_env_vars
command_substitute
```

`otool -L` on that binary lists `CoreFoundation.framework`. With `--disable-nls`, bash links only `libSystem`.

## Measurements

Measured on aarch64-darwin (macOS 26.5.1, 16 cores) with nixpkgs `b25309931cfda5f0b8805f462a29897eeae50168` (nixos-26.05). I ran a ~800-line bash test script that uses `$(LC_ALL=C sort …)` and `$(LC_ALL=C comm …)` in command substitutions, outside the sandbox, under `env -i`:

| Shell | Failed runs |
|---|---|
| `bashNonInteractive` (stdenv) | 16/22 |
| the same `bashNonInteractive` with `--disable-nls` | 0/12 |

The failures disappear only with the flag. The crash happens at low load too, and it is more frequent on a busy machine.

## The change

Darwin joins musl in passing `--disable-nls`. Bash then prints its own messages untranslated, which is already the case for the stdenv bash in practice. This rebuilds stdenv on Darwin, so it targets `staging`. Linux derivations are unchanged: `bash` instantiates to the same `.drv` on x86_64-linux before and after.

## Things done

- Built `bashNonInteractive` with this flag on aarch64-darwin at the 26.05 revision above, and ran the test above against it.
- Checked that x86_64-linux `bash` evaluates to the same derivation.
- A backport to `release-26.05` (staging-26.05) would be welcome, since 26.05 has the same crash.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588798
base-commit: db936cd59289e4a3322bb70dccc7b7e3a3f790ac
