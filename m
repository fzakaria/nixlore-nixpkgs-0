From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains.*: move pkgs to by-name
Date: Tue, 11 Aug 2026 08:22:43 +0000
Message-ID: <551369.c5250751948@nixpkgs.nixlore.dev>
In-Reply-To: <551369@nixpkgs.nixlore.dev>
References: <551369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551369#issuecomment-5250751948
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to have added a dependency on `jetbrains.jdk` on Darwin by accident somehow. Will check.

Edit, I guess it's because it's now passed to the builder as a derivation arg. It fails while evaluating derivationStrict:
```
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'intellij-idea-2026.2.0.1'
         whose name attribute is located at /nix/store/lhkb4p6m3shmsc6wx3d53pn7m3znxhyk-source/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'jdk' of derivation 'intellij-idea-2026.2.0.1'
         at /nix/store/lhkb4p6m3shmsc6wx3d53pn7m3znxhyk-source/pkgs/by-name/in/intellij-idea/package.nix:48:3:
           47|
           48|   jdk = jetbrains.jdk-no-jcef;
             |   ^
           49|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Refusing to evaluate package 'jetbrains-jdk-25.0.3-b508.4' in /nix/store/lhkb4p6m3shmsc6wx3d53pn7m3znxhyk-source/pkgs/development/compilers/jetbrains-jdk/common.nix:213 because it has problems:
       - broken: This package is broken.

       See also https://nixos.org/manual/nixpkgs/unstable#sec-problems
       To allow evaluation regardless, use:
       - Nixpkgs import: import nixpkgs { config = <below code>; }
       - NixOS: nixpkgs.config = <below code>;
       - nix-* commands: Put below code in ~/.config/nixpkgs/config.nix

         {
           problems.handlers = {
             jetbrains-jdk.broken = "warn"; # or "ignore"
           };
         }
```
