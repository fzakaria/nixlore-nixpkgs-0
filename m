From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system/activation: use structuredAttrs instead of passAsFile
Date: Sun, 22 Mar 2026 15:10:39 +0000
Message-ID: <498925.c4106426817@nixpkgs.nixlore.dev>
In-Reply-To: <498925@nixpkgs.nixlore.dev>
References: <498925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498925#issuecomment-4106426817
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to get nixpkgs ready for `structuredAttrsByDefault` and `passAsFile` is indeed not compatible with `__structuredAttrs` (see https://github.com/NixOS/nixpkgs/pull/498935#issuecomment-4047886994).

But if `__structuredAttrs` is enabled, the variables are passed to the builder via `.attrs.sh`, bypassing the argument size limit. Then, using the `printf` builtin, we also don't have problems regarding the length of the data inside the builder.

E.g., I've verified this works as a general test case:
```
let
  pkgs = import <nixpkgs> { };
  text = builtins.readFile ./1000mb.txt;
in
pkgs.runCommand "large-file" {
  __structuredAttrs = true;
  inherit text;
} ''
  printf "%s" "$text" > $out
''
```
(where the 1000MB file is large enough that setting `__structuredAttrs = false;` indeed triggers "Argument list too long" errors).
