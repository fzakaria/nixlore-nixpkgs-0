From: "Nyxonios" <Nyxonios@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-shadercross: init at 0-unstable-2025-09-18
Date: Wed, 19 Nov 2025 19:11:51 +0000
Message-ID: <461163.rc2543242300@nixpkgs.nixlore.dev>
In-Reply-To: <461163.rc2534622236@nixpkgs.nixlore.dev>
References: <461163@nixpkgs.nixlore.dev> <461163.rc2534622236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461163#discussion_r2543242300
X-GitHub-Login: Nyxonios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spirv-cross/package.nix b/pkgs/by-name/sp/spirv-cross/package.nix
> @@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
>      python3
>    ];
>  
> -  cmakeFlags = lib.optionals stdenv.hostPlatform.isLinux [
> +  cmakeFlags = lib.optionals stdenv.hostPlatform.isUnix [

Okey! I then I see two alternatives for this PR:

1. "Drop" support for Darwin for now until the "fix" in `spirv-cross` has been applied.
2. Add a `overrideAttrs` specific for Darwin and keep it there until a "fix" in `spirv-cross` has been applied. However, I know it says to not use them in the contribution docs.

What approach is most appropriate?
