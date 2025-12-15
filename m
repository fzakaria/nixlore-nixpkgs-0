From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: replace `systemdMinimal` with `systemd`
Date: Mon, 15 Dec 2025 19:37:55 +0000
Message-ID: <471084.rc2620604872@nixpkgs.nixlore.dev>
In-Reply-To: <471084.patch.317a105e1422@nixpkgs.nixlore.dev>
References: <471084@nixpkgs.nixlore.dev> <471084.patch.317a105e1422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471084#discussion_r2620604872
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
> @@ -135,7 +135,7 @@ buildGoModule (finalAttrs: {
>  
>    postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
>      RPATH=$(patchelf --print-rpath $out/bin/.podman-wrapped)
> -    patchelf --set-rpath "${lib.makeLibraryPath [ systemdMinimal ]}":$RPATH $out/bin/.podman-wrapped
> +    patchelf --set-rpath "${lib.makeLibraryPath [ systemd ]}":$RPATH $out/bin/.podman-wrapped

While at it, please add a comment explaining why we have - for the time being? - to stick to systemd here.
