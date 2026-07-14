From: "agarmu" <agarmu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: fix build on Darwin
Date: Tue, 14 Jul 2026 05:13:01 +0000
Message-ID: <541651.rc3576188573@nixpkgs.nixlore.dev>
In-Reply-To: <541651.rc3576079617@nixpkgs.nixlore.dev>
References: <541651@nixpkgs.nixlore.dev> <541651.rc3576079617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541651#discussion_r3576188573
X-GitHub-Login: agarmu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbittorrent/package.nix b/pkgs/by-name/qb/qbittorrent/package.nix
> @@ -64,6 +66,12 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    dontWrapGApps = true;
>  
> +  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {

fixed and rebased; `qbittorrent` continues to build on my device.
