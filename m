From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos-rebuild-ng: update README.md
Date: Wed, 03 Dec 2025 20:30:44 +0000
Message-ID: <467588.patch.6b7e4220686b@nixpkgs.nixlore.dev>
In-Reply-To: <467588@nixpkgs.nixlore.dev>
References: <467588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467588/commits/6b7e4220686b94a6ef09e8b674fe1277c8abf652
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit efeb11f22b212f10b83f54a69b4d8222999061e2)
---
 pkgs/by-name/ni/nixos-rebuild-ng/README.md | 94 +---------------------
 1 file changed, 3 insertions(+), 91 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/README.md b/pkgs/by-name/ni/nixos-rebuild-ng/README.md
index 49c0d7bbfa2c..8f8ef5b8db7b 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/README.md
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/README.md
@@ -1,39 +1,8 @@
 # nixos-rebuild-ng
 
-Work-in-Progress rewrite of
-[`nixos-rebuild`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh).
-
-## Why the rewrite?
-
-The current state of `nixos-rebuild` is dire: it is one of the most critical
-pieces of code we have in NixOS, but it has tons of issues:
-- The code is written in Bash, and while this by itself is not necessarily bad,
-  it means that it is difficult to do refactorings due to the lack of tooling
-  for the language
-- The code itself is a hacky mess. Changing even one line of code can cause
-  issues that affect dozens of people
-- Lack of proper testing (we do have some integration tests, but no unit tests
-  and coverage is probably pitiful)
-- The code predates some of the improvements `nix` had over the years, e.g., it
-  builds Flakes inside a temporary directory and reads the resulting symlink
-  since the code seems to predate `--print-out-paths` flag
-
-Given all of the above, improvements in the `nixos-rebuild` are difficult to
-do. A full rewrite is probably the easier way to improve the situation since
-this can be done in a separate package that will not break anyone. So this is
-an attempt of the rewrite.
-
-## Why Python?
-
-- It is the language of choice for many critical things inside `nixpkgs`, like
-  the `NixOSTest` and `systemd-boot-builder.py` activation scripts
-- It is a language with great tooling, e.g.: `mypy` for type checking, `ruff`
-  for linting, `pytest` for unit testing
-- It is a scripting language that fits well with the scope of this project
-- Python's standard library is great and it means we will need a low number of
-  external dependencies for this project. For example, `nixos-rebuild`
-  currently depends on `jq` for JSON parsing, while Python has `json` in
-  standard library
+`nixos-rebuild-ng` is a command-line tool that builds and switches your NixOS
+system to a new configuration based on your `configuration.nix` and related Nix
+files.
 
 ## Development
 
@@ -66,60 +35,3 @@ ruff check --fix .
 # format code
 ruff format .
 ```
-
-## Breaking changes
-
-While `nixos-rebuild-ng` tries to be as much of a clone of the original as
-possible, there are still some breaking changes that were done in order to
-improve the user experience. If they break your workflow in some way that is
-not possible to fix, please open an issue and we can discuss a solution.
-
-- For `--build-host` and `--target-host`, `nixos-rebuild-ng` does not allocate
-  a pseudo-TTY via SSH (e.g., `ssh -t`) anymore. The reason for this is that
-  pseudo-TTY breaks some expectations from SSH, like it mangles stdout and
-  stderr, and can
-  [break terminal output](https://github.com/NixOS/nixpkgs/issues/336967) in
-  some situations.
-  The issue is that `sudo` needs a TTY to ask for password, otherwise it will
-  fail. The solution for this is a new flag, `--ask-sudo-password`, that when
-  used with `--target-host` (`--build-host` doesn't need `sudo`), will ask for
-  the `sudo` password for the target host using Python's
-  [getpass](https://docs.python.org/3/library/getpass.html) and forward it to
-  every `sudo` request. Keep in mind that there is no check, so if you type
-  your password wrong, it will fail during activation (this can be improved
-  though)
-- When `--build-host` and `--target-host` are used together, we will use `nix
-  copy` instead of SSH'ing to build host and using
-  `nix-copy-closure --to target-host`. The reason for this is documented in PR
-  [#364698](https://github.com/NixOS/nixpkgs/pull/364698). If you do need the
-  previous behavior, you can simulate it using `ssh build-host --
-  nixos-rebuild-ng switch --target-host target-host`. If that is not the case,
-  please open an issue
-- We do some additional validation of flags, like exiting with an error when
-  `--build-host` or `--target-host` is used with `repl`, since the user could
-  assume that the `repl` would be run remotely while it always runs the local
-  machine. `nixos-rebuild` silently ignored those flags, so this
-  [may cause some issues](https://github.com/NixOS/nixpkgs/pull/363922) for
-  wrappers
-
-## Caveats
-
-- Bugs in the profile manipulation can cause corruption of your profile that
-  may be difficult to fix, so right now I only recommend using
-  `nixos-rebuild-ng` if you are testing in a VM or in a filesystem with
-  snapshots like BTRFS or ZFS. Those bugs are unlikely to be unfixable but the
-  errors can be difficult to understand. If you want to go on,
-  `nix-collect-garbage -d` and `nix store repair` are your friends
-
-## TODON'T
-
-- Nix bootstrap: it is only used for non-Flake paths and it is basically
-  useless nowadays. It was created at a time when Nix was changing frequently
-  and there was a need to bootstrap a new version of Nix before evaluating the
-  configuration (otherwise the new Nixpkgs version may have code that is only
-  compatible with a newer version of Nix). Nixpkgs now has a policy to be
-  compatible with Nix 2.18, and even if this is bumped as long we don't do
-  drastic minimum version changes this should not be an issue. Also, the daemon
-  itself always run with the previous version since even we can replace Nix in
-  `PATH` (so Nix client), but we can't replace the daemon without switching to
-  a new version.
