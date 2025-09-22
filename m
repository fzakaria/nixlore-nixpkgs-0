From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: add coqWithPackages/coqWithPackages' functions
Date: Mon, 22 Sep 2025 09:14:04 +0000
Message-ID: <444257.rc2367237724@nixpkgs.nixlore.dev>
In-Reply-To: <444257.patch.a776193f6bc7@nixpkgs.nixlore.dev>
References: <444257@nixpkgs.nixlore.dev> <444257.patch.a776193f6bc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444257#discussion_r2367237724
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/with-packages.nix b/pkgs/applications/science/logic/coq/with-packages.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  # Include stdlib by default unless it's already in the packages list
> +  allPackages =
> +    let
> +      hasStdlib = builtins.elem stdlib packages;
> +      stdlibToAdd = if (stdlib != null && !hasStdlib) then [ stdlib ] else [ ];
> +    in
> +    packages ++ stdlibToAdd;

This is pretty arbitrary. It would be nice to at least have an option to not have stdlib, otherwise the whole `withPackages` is unusable for users that don't want stdlib.
