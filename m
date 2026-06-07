From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.croniter: 6.0.0 -> 6.2.4
Date: Sun, 07 Jun 2026 19:33:42 +0000
Message-ID: <529086.rc3369955727@nixpkgs.nixlore.dev>
In-Reply-To: <529086.patch.0595fb2f6b21@nixpkgs.nixlore.dev>
References: <529086@nixpkgs.nixlore.dev> <529086.patch.0595fb2f6b21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529086#discussion_r3369955727
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/croniter/default.nix b/pkgs/development/python-modules/croniter/default.nix
> @@ -2,42 +2,56 @@
> [...]
> -  version = "6.0.0";
> +  version = "6.2.2";
>    pyproject = true;
>  
>    src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-N8UEsxOVYRSpg+ziwrB3kLHxCU/p2BzJRzkhR0glVXc=";
> +    inherit (finalAttrs) pname version;

Don't determine source URL based on `finalAttrs.pname`. It could be overridden when creating a variant of the this derivation.
