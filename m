From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: add coqWithPackages/coqWithPackages' functions
Date: Wed, 24 Sep 2025 00:59:34 +0000
Message-ID: <444257.rc2373791591@nixpkgs.nixlore.dev>
In-Reply-To: <444257.rc2367237724@nixpkgs.nixlore.dev>
References: <444257@nixpkgs.nixlore.dev> <444257.rc2367237724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444257#discussion_r2373791591
X-GitHub-Login: thomasjm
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

Okay, got it working by collecting `propagatedBuildInputs`
