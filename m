From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Wed, 24 Sep 2025 14:54:31 +0000
Message-ID: <444470.rc2376082204@nixpkgs.nixlore.dev>
In-Reply-To: <444470.patch.118c4334ecf3@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.patch.118c4334ecf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2376082204
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/cygwin/w32api/default.nix b/pkgs/os-specific/cygwin/w32api/default.nix
> @@ -0,0 +1,21 @@
> +{
> +  lib,
> +  windows,
> +}:
> +
> +windows.mingw_w64.overrideAttrs (old: {

Personally I would not `overrideAttrs`, and just make a new derivation with `src = windows.mingw_w64.src`. 

Cause these are pretty separate.
