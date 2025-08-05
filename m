From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feishin: 0.12.6 -> 0.20.0
Date: Tue, 05 Aug 2025 06:32:49 +0000
Message-ID: <428283.rc2253290261@nixpkgs.nixlore.dev>
In-Reply-To: <428283.rc2251818372@nixpkgs.nixlore.dev>
References: <428283@nixpkgs.nixlore.dev> <428283.rc2251818372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428283#discussion_r2253290261
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feishin/package.nix b/pkgs/by-name/fe/feishin/package.nix
> @@ -1,98 +1,82 @@
> [...]
>    };
>  
>    electron = electron_36;
>  in
> -buildNpmPackage {
> -  inherit pname version;
> +stdenv.mkDerivation (finalAttrs: {
> +  inherit pname version src;

> Version is still in the let statement to avoid changing the version in multiple places. Please let me know if there is a better way.

I think it would be better to move `version` out too
