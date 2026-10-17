From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] swift: 6.3.3 -> 6.4.0
Date: Sat, 17 Oct 2026 19:26:00 +0000
Message-ID: <574002.rc4304148566@nixpkgs.nixlore.dev>
In-Reply-To: <574002.patch.fa06b4b91bff@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev> <574002.patch.fa06b4b91bff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002#discussion_r4304148566
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/st/stdlib/package.nix b/pkgs/development/compilers/swift/by-name/st/stdlib/package.nix
> @@ -73,49 +77,56 @@ in
> [...]
> +              rm "''${!outputDev}/lib/swift/${swiftPlatform}/$dylibName.tbd"
> +              ln -s "''${!outputLib}/lib/$dylibName.dylib" "''${!outputDev}/lib/swift/${swiftPlatform}/$dylibName.dylib"
> +              ;;
> +            libswiftCompatibilitySpan)
> +              # Follow the SDK, which symlinks `libswiftCompatibilitySpan.tbd` to `libswiftCore.tbd`.
> +              rm "''${!outputDev}/lib/swift/${swiftPlatform}/$dylibName.tbd"
> +              ln -s libswiftCore.tbd "''${!outputDev}/lib/swift/${swiftPlatform}/$dylibName.tbd"
> +              ;&

😒 I did stare at this attribute long enough to ask for a comment that would point out `;&` is not `;;`
