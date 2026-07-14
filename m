From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: fix build on Darwin
Date: Tue, 14 Jul 2026 04:46:22 +0000
Message-ID: <541651.rc3576079617@nixpkgs.nixlore.dev>
In-Reply-To: <541651.patch.7126514edd4c@nixpkgs.nixlore.dev>
References: <541651@nixpkgs.nixlore.dev> <541651.patch.7126514edd4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541651#discussion_r3576079617
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbittorrent/package.nix b/pkgs/by-name/qb/qbittorrent/package.nix
> @@ -64,6 +66,12 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    dontWrapGApps = true;
>  
> +  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {

Could you replace this with the cmake flag `-DCMAKE_LINKER_TYPE=LLD`? Just so we aren't going behind the build system wherever possible. Otherwise, lgtm
