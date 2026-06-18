From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: fix 404 on fix-segfault-on-linux.patch
Date: Thu, 18 Jun 2026 23:57:26 +0000
Message-ID: <526617.rc3439541326@nixpkgs.nixlore.dev>
In-Reply-To: <526617.rc3436746843@nixpkgs.nixlore.dev>
References: <526617@nixpkgs.nixlore.dev> <526617.rc3436746843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526617#discussion_r3439541326
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcv-rack/package.nix b/pkgs/by-name/vc/vcv-rack/package.nix
> @@ -171,7 +171,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optionals stdenv.hostPlatform.isLinux [
>      (fetchpatch {
>        name = "fix-segfault-on-linux.patch";
> -      url = "https://github.com/VCVRack/Rack/pull/1944.patch";
> +      url = "https://github.com/VCVRack/Rack/commit/9f0eb9a0da8e9d6f1729f823555fdac2135214f0.patch";

I missed catching it earlier, but it is required to vendor this per the contribution guide:

https://github.com/NixOS/nixpkgs/blob/b191667197a6fafbf77a1eb06ed1c3d50e5b0d33/pkgs/README.md#vendoring-patches

(in this case, "has a high chance to disappear in the future due to unstable or unreliable URLs" applies)
