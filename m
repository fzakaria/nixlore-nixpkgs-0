From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fire: 1.5.0b-unstable-2025-09-20 -> 1.5.0
Date: Tue, 04 Nov 2025 17:56:54 +0000
Message-ID: <450071.rc2491571797@nixpkgs.nixlore.dev>
In-Reply-To: <450071.patch.9a2098346146@nixpkgs.nixlore.dev>
References: <450071@nixpkgs.nixlore.dev> <450071.patch.9a2098346146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450071#discussion_r2491571797
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fire/package.nix b/pkgs/by-name/fi/fire/package.nix
> @@ -162,7 +162,7 @@ stdenv.mkDerivation (finalAttrs: {
>      patchelf --add-rpath ${lib.makeLibraryPath x11Libs} $out/bin/Fire
>    '';
>  
> -  passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };

Thanks! Unfortunately, `1.5.0b` is considered to be a newer version number than `1.5.0`, so this'll try to do a downgrade. But I also don't want to think too much about the best way of excluding this right now…

I'll add that magic comment that takes the package out of the list of package that automation will submit bump PRs for, and just drop it again when one of my routine update.nix runs shows a sane bump.
