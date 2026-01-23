From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.bcrypt
Date: Fri, 23 Jan 2026 15:16:54 +0000
Message-ID: <482970.c3790726661@nixpkgs.nixlore.dev>
In-Reply-To: <482970@nixpkgs.nixlore.dev>
References: <482970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482970#issuecomment-3790726661
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Staging (most likely) works.

See:

 - https://github.com/NixOS/nixpkgs/pull/473299#pullrequestreview-3612295954
 - https://github.com/NixOS/nixpkgs/pull/474096

(I haven't bisected the fix, but from context, there's no reason to think it's not that.)

```
~/tmp/nixpkgs/staging $ git checkout -B staging NixOS/staging
branch 'staging' set up to track 'NixOS/staging'.
Reset branch 'staging'
Your branch is up to date with 'NixOS/staging'.

~/tmp/nixpkgs/staging $ nix repl -f .
Lix 2.93.3
Type :? for help.
Loading installable ''...
Added 26055 variables.
nix-repl> pkgs.python3Packages.bcrypt == pkgs.pkgsCross.aarch64-multiplatform.buildPackages.python3Packages.bcrypt
true
```
