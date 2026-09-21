From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gvisor: make the package updateable by nixpkgs-update
Date: Mon, 21 Sep 2026 16:32:40 +0000
Message-ID: <565284.rc4064242843@nixpkgs.nixlore.dev>
In-Reply-To: <565284.rc4063691739@nixpkgs.nixlore.dev>
References: <565284@nixpkgs.nixlore.dev> <565284.rc4063691739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565284#discussion_r4064242843
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gv/gvisor/package.nix b/pkgs/by-name/gv/gvisor/package.nix
> @@ -60,9 +60,35 @@ buildGoModule {
> [...]
> +    postBuild = (oldAttrs.postBuild or "") + ''
> +      cp go.mod go.sum vendor/
> +    '';
> +  };
> +
> +  preBuild = ''
> +    if [ -d vendor ]; then
> +      chmod -R u+w vendor

It was previously a fragile patch that will break on every update. With the new go tidy generation mechanism, the chmod is needed because our module-derivation `postBuild` writes `go.mod`/`go.sum` into vendor/, and FOD outputs are read-only (dir 755, files 444).
