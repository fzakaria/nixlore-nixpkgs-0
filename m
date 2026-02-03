From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] direwolf: fix dependency stuff
Date: Tue, 03 Feb 2026 00:06:49 +0000
Message-ID: <484861.rc2756532523@nixpkgs.nixlore.dev>
In-Reply-To: <484861.patch.54e4ef56f9f7@nixpkgs.nixlore.dev>
References: <484861@nixpkgs.nixlore.dev> <484861.patch.54e4ef56f9f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484861#discussion_r2756532523
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/direwolf/package.nix b/pkgs/by-name/di/direwolf/package.nix
> @@ -32,26 +39,32 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    ++ lib.optionals hamlibSupport [ hamlib ]
> -    ++ lib.optionals extraScripts [
> -      python3
> -      perl
> -      espeak
> -    ];
> +  buildInputs = [
> +    hidapi

Should `CUSTOM_EXTERNAL_DIR` (https://github.com/wb2osz/direwolf/blob/a231971a652bfb574a4bae9a5d875fbce53d2267/CMakeLists.txt#L78) be set? since it seems like direwolf's embedded its own hidapi source: https://github.com/wb2osz/direwolf/tree/1.8.1/external/hidapi
