From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.angr: 9.2.193 -> 9.2.197
Date: Thu, 05 Feb 2026 23:04:44 +0000
Message-ID: <487341.rc2771525424@nixpkgs.nixlore.dev>
In-Reply-To: <487341.r3759855371@nixpkgs.nixlore.dev>
References: <487341@nixpkgs.nixlore.dev> <487341.r3759855371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487341#discussion_r2771525424
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ue/uefi-firmware-parser/package.nix b/pkgs/by-name/ue/uefi-firmware-parser/package.nix
> @@ -5,7 +5,7 @@
>    python3,
>  }:
>  
> -python3.pkgs.buildPythonApplication rec {
> +python3.pkgs.buildPythonPackage rec {

Should be move to `pkgs/development/python-modules/uefi-firmware-parser/default.nix` and `pkgs/by-name/ue/uefi-firmware-parser/package.nix` should contain

```text
{ python3Packages }: with python3Packages; toPythonApplication uefi-firmware-parser
```
