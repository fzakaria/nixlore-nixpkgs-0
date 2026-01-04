From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Build Failures with CMake 4
Date: Sun, 04 Jan 2026 13:34:49 +0000
Message-ID: <445447.c3708092902@nixpkgs.nixlore.dev>
In-Reply-To: <445447@nixpkgs.nixlore.dev>
References: <445447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445447#issuecomment-3708092902
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DroidCoil I am unable to build a version that fails:
```nix
nix-build -E '
(import ./. { }).dwarf-fortress-packages.dwarf-fortress_0_47_05.override {
  enableDFHack = true;
  enableTWBT = true;
  enableSoundSense = true;
  enableStoneSense = true;
  enableDwarfTherapist = true;
}'
```

```
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at «string»:1:1:
            1| (import ./. { }).dwarf-fortress-packages.dwarf-fortress_0_47_05.override {
             | ^
            2|   enableDFHack = true;

       … while calling a functor (an attribute set with a '__functor' attribute)
         at /home/sigmanificient/repos/nixpkgs/lib/customisation.nix:194:20:
          193|           */
          194|           newArgs: makeOverridable f (overrideWith newArgs)
             |                    ^
          195|         );

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: function 'anonymous lambda' called with unexpected argument 'enableDwarfTherapist'
       at /home/sigmanificient/repos/nixpkgs/pkgs/games/dwarf-fortress/wrapper/default.nix:1:1:
            1| {
             | ^
            2|   stdenv,
```

##

Using
```nix
NIXPKGS_ALLOW_UNFREE=1 nix-build -E '(import ./. { }).dwarf-fortress-packages.dwarf-fortress-full.override {
  enableDFHack = true;
  enableTWBT = true;
  enableSoundSense = true;
  enableStoneSense = true;
  enableDwarfTherapist = true;
}'
```
builds properly `/nix/store/ysf4qzkh64zk00vmicf9jkjswvawzk46-dwarf-fortress-full`
