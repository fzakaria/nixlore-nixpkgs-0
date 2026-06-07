From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chai: drop
Date: Sun, 07 Jun 2026 16:23:08 +0000
Message-ID: <529152.rc3369689891@nixpkgs.nixlore.dev>
In-Reply-To: <529152.patch.7139ca02789f@nixpkgs.nixlore.dev>
References: <529152@nixpkgs.nixlore.dev> <529152.patch.7139ca02789f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529152#discussion_r3369689891
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chai/default.nix b/pkgs/development/python-modules/chai/default.nix
> @@ -2,18 +2,23 @@
> [...]
> +  pyproject = true;
> +
> +  __structuredAttrs = true;
>  
>    src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "ff8d2b6855f660cd23cd5ec79bd10264d39f24f6235773331b48e7fcd637d6cc";
> +    inherit (finalAttrs) pname version;

Inheriting `pname` for source address construction is discouraged, as `pname` would be overridden to express package variants.

(IMO, it was a design flaw that `fetchPypi` chose this argument name.)
