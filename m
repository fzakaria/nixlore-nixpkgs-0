From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: add coqWithPackages/coqWithPackages' functions
Date: Tue, 23 Sep 2025 08:40:35 +0000
Message-ID: <444257.rc2371592757@nixpkgs.nixlore.dev>
In-Reply-To: <444257.rc2367237724@nixpkgs.nixlore.dev>
References: <444257@nixpkgs.nixlore.dev> <444257.rc2367237724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444257#discussion_r2371592757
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

stdlib is a dependency of bignums, so asking for bignums should get you stdlib, all dependencies are encoded as `propagatedBuildInputs`, maybe this is what should be taken into account?
