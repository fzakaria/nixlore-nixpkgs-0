From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] python3: 3.13 -> 3.14
Date: Sat, 30 May 2026 05:20:43 +0000
Message-ID: <521373.c4581787453@nixpkgs.nixlore.dev>
In-Reply-To: <521373@nixpkgs.nixlore.dev>
References: <521373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521373#issuecomment-4581787453
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says adb4fccdc759cc12b4791e486df9412190a308d9 `python3: 3.13 -> 3.14` caused eval failures for `noto-fonts-color-emoji`:

```
$ nix-instantiate -A noto-fonts-color-emoji
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'noto-fonts-color-emoji-2.051'
         whose name attribute is located at /tmp/bisect/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'nativeBuildInputs' of derivation 'noto-fonts-color-emoji-2.051'
         at /tmp/bisect/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:719:11:
          718|           depsBuildBuild = buildBuildOutputs;
          719|           nativeBuildInputs = buildHostOutputs;
             |           ^
          720|           depsBuildTarget = buildTargetOutputs;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: fs-2.4.16 not supported for interpreter python3.14
```

Probably via `python3Packages.psautohint`:

```
$ nix-instantiate -A noto-fonts-color-emoji --show-trace |& grep attr
         whose name attribute is located at /tmp/bisect/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11
       … while evaluating attribute 'nativeBuildInputs' of derivation 'noto-fonts-color-emoji-2.051'
       … while evaluating the attribute 'out.outPath'
         whose name attribute is located at /tmp/bisect/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11
       … while evaluating attribute 'propagatedBuildInputs' of derivation 'nototools-0.3.2'
       … while evaluating the attribute 'out.outPath'
       … while evaluating the attribute 'out.outPath'
         whose name attribute is located at /tmp/bisect/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11
       … while evaluating attribute 'propagatedBuildInputs' of derivation 'python3.14-psautohint-2.4.0'
```
