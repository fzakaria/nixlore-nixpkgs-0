From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencolorio: fix i686 build
Date: Tue, 30 Jun 2026 08:48:01 +0000
Message-ID: <536904.rc3497399118@nixpkgs.nixlore.dev>
In-Reply-To: <536904.patch.60d2b77df53a@nixpkgs.nixlore.dev>
References: <536904@nixpkgs.nixlore.dev> <536904.patch.60d2b77df53a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536904#discussion_r3497399118
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencolorio/package.nix b/pkgs/by-name/op/opencolorio/package.nix
> @@ -68,7 +68,9 @@ stdenv.mkDerivation rec {
>  
>    # Gcc blindly tries to optimize all float operations instead of just marked ones.
>    # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=122304
> -  env.CXXFLAGS = "-ffp-contract=on";
> +  env.CXXFLAGS = lib.concatStringsSep " " (
> +    [ "-ffp-contract=on" ] ++ (lib.optional stdenv.hostPlatform.isi686 "-mfpmath=sse -msse2")

```suggestion
    [ "-ffp-contract=on" ] ++ lib.optional stdenv.hostPlatform.isi686 "-mfpmath=sse -msse2"
```
