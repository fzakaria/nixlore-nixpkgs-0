From: "AhmedAmrNabil" <AhmedAmrNabil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gpu-screen-recorder: add overlayUI option with UI package
Date: Mon, 11 May 2026 21:41:38 +0000
Message-ID: <519117.rc3222318982@nixpkgs.nixlore.dev>
In-Reply-To: <519117.rc3222010199@nixpkgs.nixlore.dev>
References: <519117@nixpkgs.nixlore.dev> <519117.rc3222010199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519117#discussion_r3222318982
X-GitHub-Login: AhmedAmrNabil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  postInstall = ''
> +    wrapProgram "$out/bin/${finalAttrs.meta.mainProgram}" \
> +      --prefix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}" \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libglvnd ]}"
> +  '';
> +
> +  passthru.updateScript = gitUpdater { };

From nix-update repo:

> automatically figure out the latest version of packages from:
BitBucket
Codeberg
crates.io
Gitea
GitHub
GitLab
PyPi
RubyGems.org
Sourcehut
Savannah

The gpu-screen-recoder repos are hosted using cgit, so it doesn't work here.
