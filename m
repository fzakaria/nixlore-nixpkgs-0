From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gpu-screen-recorder: add overlayUI option with UI package
Date: Mon, 11 May 2026 20:41:21 +0000
Message-ID: <519117.rc3222010199@nixpkgs.nixlore.dev>
In-Reply-To: <519117.patch.1ee6dd7581c4@nixpkgs.nixlore.dev>
References: <519117@nixpkgs.nixlore.dev> <519117.patch.1ee6dd7581c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519117#discussion_r3222010199
X-GitHub-Login: keenanweaver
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

I _think_ the preferred way to do this now is with `nix-update-script` like this, but could be wrong.

``` nix
  passthru.updateScript = nix-update-script {
    extraArgs = [ "--version=branch" ];
  };
```
