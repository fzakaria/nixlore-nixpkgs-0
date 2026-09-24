From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warzone2100: fix build with vulkan-headers 1.4.350+
Date: Thu, 24 Sep 2026 14:56:10 +0000
Message-ID: <564173.rc4095038250@nixpkgs.nixlore.dev>
In-Reply-To: <564173.rc4036582692@nixpkgs.nixlore.dev>
References: <564173@nixpkgs.nixlore.dev> <564173.rc4036582692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564173#discussion_r4095038250
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warzone2100/package.nix b/pkgs/by-name/wa/warzone2100/package.nix
> @@ -57,6 +58,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # Build and runtime compatibility with vulkan-headers 1.4.350+, backported
> +  # from upstream master. Can be dropped on the next version bump.
> +  # https://github.com/Warzone2100/warzone2100/pull/4918
> +  # https://github.com/Warzone2100/warzone2100/pull/5026
> +  patches = [
> +    (fetchpatch {
> +      name = "vulkan-headers-1.4.350-drop-deprecated-colorspace-alias.patch";
> +      url = "https://github.com/Warzone2100/warzone2100/commit/ac504348136e22f434fc3d7c81ec0a0605f206a8.patch";

Good catch, copied the wrong hashes. Fixed now!
