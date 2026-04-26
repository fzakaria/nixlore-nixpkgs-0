From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: 2.4.16 -> 2.4.18
Date: Sun, 26 Apr 2026 11:44:10 +0000
Message-ID: <512919.rc3143421863@nixpkgs.nixlore.dev>
In-Reply-To: <512919.patch.ec577f7f6289@nixpkgs.nixlore.dev>
References: <512919@nixpkgs.nixlore.dev> <512919.patch.ec577f7f6289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512919#discussion_r3143421863
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups/package.nix b/pkgs/by-name/cu/cups/package.nix
> @@ -21,15 +21,16 @@
>    libpaper ? null,
>    coreutils,
>    nixosTests,
> +  fetchpatch2,
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {

Migration to the `finalAttrs` pattern is a very good idea. Since it is unrelated to the update, I suggest to do it in a separate commit.
