From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdp-tools: strip debug info from test binaries
Date: Sun, 05 Jul 2026 07:44:51 +0000
Message-ID: <538590.rc3524496475@nixpkgs.nixlore.dev>
In-Reply-To: <538590.patch.905b0253a61d@nixpkgs.nixlore.dev>
References: <538590@nixpkgs.nixlore.dev> <538590.patch.905b0253a61d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538590#discussion_r3524496475
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdp-tools/package.nix b/pkgs/by-name/xd/xdp-tools/package.nix
> @@ -92,6 +92,13 @@ stdenv.mkDerivation (finalAttrs: {
>      nuke-refs "$lib"/lib/bpf/*.o
>    '';
>  
> +  stripDebugList = [
> +    "bin"
> +    "lib"
> +    "sbin"

OK, but let's not put `sbin` in there.  That's just a trivial symlink to `bin`.
