From: "Kazuto" <Kazuto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zsh-powerlevel10k: gitstatus binaries missing on aarch64-darwin causing shell hang
Date: Tue, 10 Mar 2026 14:23:59 +0000
Message-ID: <498550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498550
X-GitHub-Login: Kazuto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Description:**
The `zsh-powerlevel10k` package on `aarch64-darwin` (macOS Apple Silicon) is missing gitstatus binaries in the expected location, causing Powerlevel10k to fail initialization and hang the shell on startup.

**Steps to Reproduce:**
1. Install `zsh-powerlevel10k` on macOS Apple Silicon via Nix
2. Configure zsh to load Powerlevel10k as a plugin or oh-my-zsh theme
3. Open a new zsh shell
4. Shell hangs with error: `gitstatus failed to initialize`

**Expected Behavior:**
Gitstatus daemon binaries should be present in `<p10k-path>/gitstatus/usrbin/` directory (e.g., `gitstatusd-darwin-arm64`), allowing Powerlevel10k to initialize properly.

**Actual Behavior:**
The `usrbin/` directory only contains `.gitkeep` file with no binaries:
```
$ ls -la <p10k-nix-store-path>/share/zsh-powerlevel10k/gitstatus/usrbin/
total 0
drwx------   3 user  staff   96 Jan  1  1970 .
drwx------  24 user  staff  768 Jan  1  1970 ..
-rwx------   1 user  staff    0 Jan  1  1970 .gitkeep
```
**Platform:**
- System: macOS (Darwin)
- Architecture: aarch64-darwin (Apple Silicon)
- Package: `zsh-powerlevel10k`
- Nix version: 2.x

**Additional Context:**
- `gitstatus` is listed as a dependency (`nix-store -q --tree` shows it)
- The same configuration works correctly on `x86_64-linux` (NixOS)
- Workaround: Setting `POWERLEVEL9K_DISABLE_GITSTATUS=true` disables the daemon and uses native vcs_info instead

**Possible Fix:**
The package derivation for Darwin should ensure gitstatus binaries are properly linked/copied to the `usrbin/` directory, similar to how it's done on Linux.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498550
