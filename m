From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bzip2: patch CVE-2026-42250
Date: Sun, 31 May 2026 22:36:22 +0000
Message-ID: <526529.rc3331038091@nixpkgs.nixlore.dev>
In-Reply-To: <526529.patch.a7b6fa34c1c4@nixpkgs.nixlore.dev>
References: <526529@nixpkgs.nixlore.dev> <526529.patch.a7b6fa34c1c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526529#discussion_r3331038091
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/bzip2/default.nix b/pkgs/tools/compression/bzip2/default.nix
> @@ -27,9 +28,12 @@ stdenv.mkDerivation (
> [...]
>      };
>  
> -    patchFlags = [ "-p0" ];
> -
>      patches = [
> +      (fetchurl {
> +        name = "CVE-2026-42250.patch";
> +        url = "https://sourceware.org/cgit/bzip2/patch/?id=35d122a3df8b0cc4082a4d89fdc6ee99f375fe67";

I'm not 100% sure cgit generates a stable output but we can't use `fetchpatch` here. Should we rather vendor the patch?
