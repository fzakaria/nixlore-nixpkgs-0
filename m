From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] various: add iOS and iOS simulator cross-compilation
Date: Mon, 05 Oct 2026 05:37:30 +0000
Message-ID: <512100.rc4181005764@nixpkgs.nixlore.dev>
In-Reply-To: <512100.patch.fb964eb4a361@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev> <512100.patch.fb964eb4a361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100#discussion_r4181005764
X-GitHub-Login: DimitarNestorov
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

Xcode 12.3 is extremely outdated. In iOS development the recommended SDK version is always the latest public available version which also means you need the latest Xcode.

Let's change the default Xcode in `pkgs/os-specific/darwin/xcode/default.nix` to be the latest? 
```nix
xcode = xcode_27; # Always latest version
```

And then let's remove the `xcodeVer` definitions from `lib/systems/examples.nix` so this always defaults to the latest Xcode?
