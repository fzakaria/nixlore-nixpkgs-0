From: "mikeBoterf" <mikeBoterf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lutris (mbedtls_2 dependency)
Date: Sun, 26 Oct 2025 08:44:21 +0000
Message-ID: <454995.c3448215043@nixpkgs.nixlore.dev>
In-Reply-To: <454995@nixpkgs.nixlore.dev>
References: <454995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454995#issuecomment-3448215043
X-GitHub-Login: mikeBoterf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that openrgb-0.9 might be an issue as well
```
    … while evaluating derivation 'openrgb-0.9'
         whose name attribute is located at /nix/store/b45s66y7nkdamwfzcinj9s34wh2wnyp9-source/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'buildInputs' of derivation 'openrgb-0.9'
         at /nix/store/b45s66y7nkdamwfzcinj9s34wh2wnyp9-source/pkgs/stdenv/generic/make-derivation.nix:535:13:
          534|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          535|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          536|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

       … in the condition of the assert statement
         at /nix/store/b45s66y7nkdamwfzcinj9s34wh2wnyp9-source/lib/customisation.nix:401:15:
          400|             outPath =
          401|               assert condition;
             |               ^
          402|               drv.${outputName}.outPath;

       … while evaluating the attribute 'handled'
         at /nix/store/b45s66y7nkdamwfzcinj9s34wh2wnyp9-source/pkgs/stdenv/generic/check-meta.nix:653:9:
          652|         # or, alternatively, just output a warning message.
          653|         handled = (
             |         ^
          654|           if valid == "yes" then

       … from call site
         at /nix/store/b45s66y7nkdamwfzcinj9s34wh2wnyp9-source/pkgs/stdenv/generic/check-meta.nix:657:14:
          656|           else if valid == "no" then
          657|             (handleEvalIssue { inherit meta attrs; } { inherit (validity) reason errormsg; })
             |              ^
          658|           else if valid == "warn" then

       … while calling 'handleEvalIssue'
         at /nix/store/b45s66y7nkdamwfzcinj9s34wh2wnyp9-source/pkgs/stdenv/generic/check-meta.nix:301:5:
          300|     { meta, attrs }:
          301|     {
             |     ^
          302|       reason,

       … while calling the 'throw' builtin
         at /nix/store/b45s66y7nkdamwfzcinj9s34wh2wnyp9-source/pkgs/stdenv/generic/check-meta.nix:318:5:
          317|     in
          318|     handler msg;
             |     ^
          319|

       error: Package ‘mbedtls-2.28.10’ in /nix/store/b45s66y7nkdamwfzcinj9s34wh2wnyp9-source/pkgs/development/libraries/mbedtls/generic.nix:68 is marked as insecure, refusing to evaluate.****

```
