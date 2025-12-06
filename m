From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pypy2 and 3 exception probably wrong
Date: Sat, 06 Dec 2025 16:09:26 +0000
Message-ID: <468459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468459
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This code is likely wrong:

https://github.com/NixOS/nixpkgs/blob/dc55488e60c02e9125ea9f42e32235ff55b2f435/pkgs/build-support/writers/scripts.nix#L1202

It probably should be
```nix
if pythonPackages != pkgs.pypy2Packages && pythonPackages != pkgs.pypy3Packages then
```
As checked by this snippet:
```sh
❯ nix repl
Lix 2.94.0
Type :? for help.
nix-repl> :l <nixpkgs>
Added 25401 variables.

nix-repl> "fnord" != pkgs.pypy2Packages || "fnord" != pkgs.pypy3Packages
true

nix-repl> pkgs.pypy2Packages != pkgs.pypy2Packages || pkgs.pypy2Packages != pkgs.pypy3Packages
true

nix-repl> pkgs.pypy3Packages != pkgs.pypy2Packages || pkgs.pypy3Packages != pkgs.pypy3Packages  
true
```
To me that means this will never be false, so pypy will always get the same treatment as all other python versions.

Not sure wether the correct conclusion is to remove that if entirely, (so pypy gets treated the same way, as it did for the last year and it seems nobody noticed) or if we should fix the condition.

As I am not an actual user of pypy, it's hard for me to say / test, but since this cam up as part of https://github.com/NixOS/nixpkgs/issues/461884 I did want to report separately to ensure it doesn't get lost in the noise.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/468459
