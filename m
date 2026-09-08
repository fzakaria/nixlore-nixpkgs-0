From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lix: 2.95.2 -> 2.95.3
Date: Tue, 08 Sep 2026 19:58:43 +0000
Message-ID: <559191.rc3961732887@nixpkgs.nixlore.dev>
In-Reply-To: <559191.rc3961725294@nixpkgs.nixlore.dev>
References: <559191@nixpkgs.nixlore.dev> <559191.rc3961725294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559191#discussion_r3961732887
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
> @@ -216,23 +217,7 @@ lib.makeExtensible (
> [...]
> -
> -        cargoDeps = rustPlatform.fetchCargoVendor {
> -          name = "lix-${version}";
> -          inherit src;
> -          hash = "sha256-a5XtutX+NS4wOqxeqbscWZMs99teKick5+cQfbCRGxQ=";
> -        };
> -
> +      lix-args = (import ./2.95.nix { inherit fetchFromGitea rustPlatform nix-update-script; }) // {

It would perhaps be better to make the update script work out of the box in the single file or to apply the extraction to all versions in that file.
