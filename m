From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lix: 2.95.2 -> 2.95.3
Date: Tue, 08 Sep 2026 20:45:12 +0000
Message-ID: <559191.rc3962096525@nixpkgs.nixlore.dev>
In-Reply-To: <559191.rc3961725294@nixpkgs.nixlore.dev>
References: <559191@nixpkgs.nixlore.dev> <559191.rc3961725294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559191#discussion_r3962096525
X-GitHub-Login: TyceHerrman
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

Keeping a single file would require restricting the updater’s hash replacements to the 2.95 definition. I chose a separate file to provide that isolation with the existing updater. I initially left the other versions inline to limit the refactor to the version gaining an updater, but I agree it would be better to apply the same extraction consistently to all versions.
