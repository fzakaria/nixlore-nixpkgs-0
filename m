From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qrcodegen: init at 1.8.0
Date: Tue, 12 Aug 2025 15:49:19 +0000
Message-ID: <432987.rc2270365881@nixpkgs.nixlore.dev>
In-Reply-To: <432987.rc2268536706@nixpkgs.nixlore.dev>
References: <432987@nixpkgs.nixlore.dev> <432987.rc2268536706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432987#discussion_r2270365881
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qrcodegen/default.nix b/pkgs/development/python-modules/qrcodegen/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "qrcodegen";
> +  pyproject = true;
> +
> +  inherit (qrcodegen)
> +    version
> +    src
> +    meta

Inheriting meta yields a wrong `meta.position`:

```
nix-repl> python3.pkgs.qrcodegen.meta.position
".../nixpkgs/pkgs/by-name/qr/qrcodegen/package.nix:46"
```
