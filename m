From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate buildPythonPackage to `finalAttrs`
Date: Mon, 20 Apr 2026 01:33:27 +0000
Message-ID: <510587.rc3107861703@nixpkgs.nixlore.dev>
In-Reply-To: <510587.rc3104890003@nixpkgs.nixlore.dev>
References: <510587@nixpkgs.nixlore.dev> <510587.rc3104890003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510587#discussion_r3107861703
X-GitHub-Login: mdaniels5757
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

It breaks eval of meta.changelog of the overridden package, see https://github.com/NixOS/nixpkgs/actions/runs/24512820092/job/71648414269.
