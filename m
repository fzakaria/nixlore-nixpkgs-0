From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veloren: fixed to support darwin
Date: Tue, 19 May 2026 20:43:06 +0000
Message-ID: <521756.rc3269499150@nixpkgs.nixlore.dev>
In-Reply-To: <521756.patch.62b227cea0f3@nixpkgs.nixlore.dev>
References: <521756@nixpkgs.nixlore.dev> <521756.patch.62b227cea0f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521756#discussion_r3269499150
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veloren/package.nix b/pkgs/by-name/ve/veloren/package.nix
> @@ -15,20 +17,24 @@
> [...]
> -
>  rustPlatform.buildRustPackage {
>    pname = "veloren";
> -  inherit version;
> +
> +  # Note: use this to get the release metadata
> +  # https://gitlab.com/api/v4/projects/10174980/repository/tags/v{version}
> +  version = "0.18.0";

Can you keep this where it was? That way the variables that need to changed when updating the package are all in one place.
