From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix: Evaluation warnings when evaluating `nix.tests.simpleUefiSystemdBoot`
Date: Thu, 30 Apr 2026 14:25:15 +0000
Message-ID: <514435.c4353273232@nixpkgs.nixlore.dev>
In-Reply-To: <514435@nixpkgs.nixlore.dev>
References: <514435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514435#issuecomment-4353273232
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You probably mean `nixosTests.installer.simpleUefiSystemdBoot` right?

No, not really. I didn’t know that `nixosTests.installer.simpleUefiSystemdBoot` existed when I filed this bug. That being said, this Nix expression evaluates to `true` which indicates that `nix.tests.simpleUefiSystemdBoot` is the same as `nixosTests.installer.simpleUefiSystemdBoot`:
```nix
# This file is dedicated to the public domain using 🅭🄍1.0:
# <https://creativecommons.org/publicdomain/zero/1.0>.
let
  nixpkgsCommit = "4b2eb49721ef6c36b65bd175546f60823142af18";
  nixpkgsDirectory = builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsCommit}.tar.gz";
    sha256 = "0919iv5p0rn7in90z7rs73479rdv1fwqfxbfaldrk9wmy7y84afr";
  };
  pkgs = import nixpkgsDirectory { };
in
pkgs.nix.tests.simpleUefiSystemdBoot == pkgs.nixosTests.installer.simpleUefiSystemdBoot
```
Would it be better if I referred to it as `nixosTests.installer.simpleUefiSystemdBoot` instead of `nix.tests.simpleUefiSystemdBoot`?
