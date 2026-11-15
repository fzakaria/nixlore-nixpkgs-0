From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gg-jj: fix build by forcing zstd lib
Date: Sun, 15 Nov 2026 18:55:56 +0000
Message-ID: <588390.rc4579729025@nixpkgs.nixlore.dev>
In-Reply-To: <588390.rc4578090904@nixpkgs.nixlore.dev>
References: <588390@nixpkgs.nixlore.dev> <588390.rc4578090904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588390#discussion_r4579729025
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gg/gg-jj/package.nix b/pkgs/by-name/gg/gg-jj/package.nix
> @@ -51,6 +58,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    buildInputs = [
>      openssl
> +    pkgs.zstd

It's required in this case. Plain `zstd` gets you ~`python3Packages.zstd` (the python bindings to zstd)~ 


Update: I was wrong.
