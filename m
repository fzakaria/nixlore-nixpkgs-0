From: "lagerstrom" <lagerstrom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feishin: 0.12.6 -> 0.20.0
Date: Mon, 04 Aug 2025 19:53:23 +0000
Message-ID: <428283.rc2252443501@nixpkgs.nixlore.dev>
In-Reply-To: <428283.rc2251818372@nixpkgs.nixlore.dev>
References: <428283@nixpkgs.nixlore.dev> <428283.rc2251818372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428283#discussion_r2252443501
X-GitHub-Login: lagerstrom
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

I have moved `pname` , `src` out from the `let` statement. Version is still in the `let` statement to avoid changing the `version` in multiple places . Please let me know if there is a better way.
