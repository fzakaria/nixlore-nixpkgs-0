From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-duo: init at 8.57.1
Date: Mon, 08 Dec 2025 04:03:17 +0000
Message-ID: <468179.rc2596964955@nixpkgs.nixlore.dev>
In-Reply-To: <468179.patch.02b6c956b456@nixpkgs.nixlore.dev>
References: <468179@nixpkgs.nixlore.dev> <468179.patch.02b6c956b456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468179#discussion_r2596964955
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-duo/package.nix b/pkgs/by-name/gi/gitlab-duo/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  patches = [
> +    # HACK https://github.com/NixOS/nixpkgs/issues/408720
> +    # Fix packages locked but without hash, or even missing
> +    ./missing-hashes.patch
> +  ];
> +
> +  postPatch = ''
> +    # PATCH: Only build for the current platform, not all targets

Move comment outside if not needed
