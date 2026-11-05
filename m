From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftPackages.stdlib: disable LTO on aarch64-linux
Date: Thu, 05 Nov 2026 03:06:35 +0000
Message-ID: <583385.rc4476168245@nixpkgs.nixlore.dev>
In-Reply-To: <583385.patch.de0258e61715@nixpkgs.nixlore.dev>
References: <583385@nixpkgs.nixlore.dev> <583385.patch.de0258e61715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583385#discussion_r4476168245
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/st/stdlib/package.nix b/pkgs/development/compilers/swift/by-name/st/stdlib/package.nix
> @@ -12,8 +12,11 @@ let
> [...]
>    libraryExtension = stdenv.hostPlatform.extensions.library;
>  
> -  # Swift 6.2 is used as a bootstrap compiler. Disable LTO for its stdlib to improve build time.
> -  enableLTO = lib.versions.majorMinor swift_release != "6.2";
> +  enableLTO =
> +    # Swift 6.2 is used as a bootstrap compiler. Disable LTO for its stdlib to improve build time.
> +    lib.versions.majorMinor swift_release != "6.2"
> +    # Enable LTO in the stdlib causes `swiftc` to crash in the `MandatoryAllocBoxToStack` on aarch64-linux

```suggestion
    # Enabling LTO in the stdlib causes `swiftc` to crash in the `MandatoryAllocBoxToStack` on aarch64-linux
```
