From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] treewide: drop Qt5 versions of Plasma, Gear, Deepin, Maui, friends
Date: Fri, 22 Aug 2025 21:44:14 +0000
Message-ID: <430298.c3215751873@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298#issuecomment-3215751873
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removal of `nixos/tests/plasma-bigscreen.nix` broke a few references in` master`:

```
$ nix build --no-link -f. nixosTests.plasma-bigscreen
error:
       … while evaluating a branch condition
         at nixos/tests/all-tests.nix:115:9:
          114|         tree:
          115|         if tree ? recurseForDerivations && tree.recurseForDerivations then
             |         ^
          116|           mapAttrs (k: findTests) (builtins.removeAttrs tree [ "recurseForDerivations" ])

       … in the left operand of the AND (&&) operator
         at nixos/tests/all-tests.nix:115:41:
          114|         tree:
          115|         if tree ? recurseForDerivations && tree.recurseForDerivations then
             |                                         ^
          116|           mapAttrs (k: findTests) (builtins.removeAttrs tree [ "recurseForDerivations" ])

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: path 'nixos/tests/plasma-bigscreen.nix' does not exist
```
