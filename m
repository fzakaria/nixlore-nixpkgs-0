From: "DmitrySkibitsky" <DmitrySkibitsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotifast: 0.14.2 -> 0.17.1
Date: Tue, 03 Nov 2026 09:25:43 +0000
Message-ID: <581691.rc4452855170@nixpkgs.nixlore.dev>
In-Reply-To: <581691.rc4452842789@nixpkgs.nixlore.dev>
References: <581691@nixpkgs.nixlore.dev> <581691.rc4452842789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581691#discussion_r4452855170
X-GitHub-Login: DmitrySkibitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotifast/package.nix b/pkgs/by-name/sp/spotifast/package.nix
> @@ -77,6 +77,11 @@ rustPlatform.buildRustPackage rec {
>  
>    nativeCheckInputs = lib.optionals stdenv.hostPlatform.isLinux [ dbus ];
>  
> +  # Orphan soloist process never appears in the Nix sandbox; upstream CI runs it outside Nix. (https://github.com/crmne/spotifast/commit/fdbb61230b78648b76ff53611b80d882caea8d73)
> +  cargoTestFlags = [
> +    "--skip=soloist::tests::reclaims_a_leftover_soloist_from_this_installation"

@Cleboost Please check this
