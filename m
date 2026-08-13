From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flycast: fix darwin build
Date: Thu, 13 Aug 2026 08:46:04 +0000
Message-ID: <547070.rc3773794263@nixpkgs.nixlore.dev>
In-Reply-To: <547070.rc3769001569@nixpkgs.nixlore.dev>
References: <547070@nixpkgs.nixlore.dev> <547070.rc3769001569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547070#discussion_r3773794263
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flycast/package.nix b/pkgs/by-name/fl/flycast/package.nix
> @@ -29,32 +30,57 @@ stdenv.mkDerivation (finalAttrs: {
>      fetchSubmodules = true;
>    };
>  
> +  patches = lib.optionals stdenv.hostPlatform.isDarwin [

Good point, especially since I patch Apple-specific element anyway.
