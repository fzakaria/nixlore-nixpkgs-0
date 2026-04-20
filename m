From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate buildPythonPackage to `finalAttrs`
Date: Mon, 20 Apr 2026 12:21:17 +0000
Message-ID: <510587.rc3110564358@nixpkgs.nixlore.dev>
In-Reply-To: <510587.rc3104890003@nixpkgs.nixlore.dev>
References: <510587@nixpkgs.nixlore.dev> <510587.rc3104890003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510587#discussion_r3110564358
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/irrd/package.nix b/pkgs/by-name/ir/irrd/package.nix
> @@ -50,11 +50,15 @@ let
> [...]
> +          fetchPypi {
> +            inherit (oldAttrs) pname;
> +            inherit version;
> +            hash = "sha256-gW66L7djPo4nHjd/UN18IPYFo956wzSqM+p1AZF/qnw=";
> +          }
> +          // {
> +            tag = version;
> +          };

I'm aware of that. But my understanding is that it still shouldn't cause eval to fail cause it's not an attribute that's being evaluated. Or is the meta of every package that's ever built when building all of the attributes that can be reached recursively (while only looking at attrsets that we recurse into) evaluated?
