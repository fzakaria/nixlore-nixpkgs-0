From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.saxonche: 12.9.0 -> 13.1.0
Date: Thu, 15 Oct 2026 15:13:48 +0000
Message-ID: <530779.rc4284793962@nixpkgs.nixlore.dev>
In-Reply-To: <530779.patch.32be25861ab1@nixpkgs.nixlore.dev>
References: <530779@nixpkgs.nixlore.dev> <530779.patch.32be25861ab1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530779#discussion_r4284793962
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/saxonche/default.nix b/pkgs/development/python-modules/saxonche/default.nix
> @@ -7,8 +7,11 @@
>    stdenv,
>    zlib,
>  }:
> +assert python.implementation == "cpython";
> +
>  let
> -  pythonVersionNoDot = builtins.replaceStrings [ "." ] [ "" ] python.pythonVersion;
> +  interpreter = "cp${builtins.replaceStrings [ "." ] [ "" ] python.pythonVersion}";

```suggestion
  interpreter = "cp${builtins.replaceString "." "" python.pythonVersion}";
```
