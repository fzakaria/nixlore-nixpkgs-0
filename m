From: "insipx" <insipx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] various: add iOS and iOS simulator cross-compilation
Date: Tue, 06 Oct 2026 16:42:53 +0000
Message-ID: <512100.rc4198011071@nixpkgs.nixlore.dev>
In-Reply-To: <512100.rc4181005764@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev> <512100.rc4181005764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100#discussion_r4198011071
X-GitHub-Login: insipx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/by-name/io/iosSdkPkgs/package.nix b/pkgs/os-specific/darwin/by-name/io/iosSdkPkgs/package.nix
> @@ -2,65 +2,99 @@
> [...]
>  
> -  minSdkVersion = stdenv.targetPlatform.minSdkVersion or "9.0";
> +  # Resolve xcodeVer from targetPackages (its hostPlatform is the iOS crossSystem).
> +  # buildPackages would fall back to the xcode_12_3 default.
> +  targetXcodeVer = targetPackages.stdenv.hostPlatform.xcodeVer or null;
> +  xcodeAttr =
> +    if targetXcodeVer != null then
> +      "xcode_${lib.replaceStrings [ "." ] [ "_" ] targetXcodeVer}"

fixed!
