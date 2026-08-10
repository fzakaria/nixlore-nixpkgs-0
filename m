From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamos-devkit: 0.20240216.0 -> 0.20260803.0
Date: Mon, 10 Aug 2026 22:00:46 +0000
Message-ID: <551182.rc3753723596@nixpkgs.nixlore.dev>
In-Reply-To: <551182.patch.4643e0015898@nixpkgs.nixlore.dev>
References: <551182@nixpkgs.nixlore.dev> <551182.patch.4643e0015898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551182#discussion_r3753723596
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steamos-devkit/package.nix b/pkgs/by-name/st/steamos-devkit/package.nix
> @@ -39,6 +41,33 @@ let
> [...]
> +      rev = version;
> +      fetchSubmodules = true;
> +      sha256 = "sha256-oSekemXXofQFSBa6UqiuW8311sgV6JSb4vInBJEvVu0=";
> +    };
> +
> +    postPatch = ''
> +      substituteInPlace xdialog/__init__.py --replace-fail "'which'" "'${which}/bin/which'"
> +      substituteInPlace xdialog/__init__.py --replace-fail "'yad'" "'${yad}/bin/yad'"

```suggestion
      substituteInPlace xdialog/__init__.py --replace-fail "'which'" "'${lib.getExe which}'"
      substituteInPlace xdialog/__init__.py --replace-fail "'yad'" "'${lib.getExe yad}'"
```
