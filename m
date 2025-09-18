From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rido: init at 0.6.0
Date: Thu, 18 Sep 2025 03:21:01 +0000
Message-ID: <443904.rc2357410889@nixpkgs.nixlore.dev>
In-Reply-To: <443904.rc2357062799@nixpkgs.nixlore.dev>
References: <443904@nixpkgs.nixlore.dev> <443904.rc2357062799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443904#discussion_r2357410889
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rido/package.nix b/pkgs/by-name/ri/rido/package.nix
> @@ -0,0 +1,28 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  openssl,
> +  pkg-config,

For Nixpkgs things it is generally better to use OpenSSL because RusTLS will not be patched ever until this package has an update. While if it is linked with openssl, whenever nixpkgs bumps openssl it benefits from security patches.
