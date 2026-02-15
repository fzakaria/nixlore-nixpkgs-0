From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caffeine: Build from source
Date: Sun, 15 Feb 2026 13:38:33 +0000
Message-ID: <470804.rc2809307964@nixpkgs.nixlore.dev>
In-Reply-To: <470804.patch.ff3a83476cde@nixpkgs.nixlore.dev>
References: <470804@nixpkgs.nixlore.dev> <470804.patch.ff3a83476cde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470804#discussion_r2809307964
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caffeine/package.nix b/pkgs/by-name/ca/caffeine/package.nix
> @@ -1,28 +1,69 @@
> [...]
> +    mv $BINNAME $APPDIR/Contents/MacOS
> +
> +    substitute Info.plist $APPDIR/Contents/Info.plist \
> +      --replace-fail \''${EXECUTABLE_NAME} $BINNAME \
> +      --replace-fail $\(PRODUCT_BUNDLE_IDENTIFIER\) com.intelliscapesolutions.caffeine \
> +      --replace-fail \''${PRODUCT_NAME} Caffeine
> +    # Update LSMinimumSystemVersion to 11.5 (based on value in upstream's pre-built app)
> +    sed -Ei '/<key>LSMinimumSystemVersion<\/key>/{n; s/(<string>)10.6(<\/string>)/\111.5\2/}' $APPDIR/Contents/Info.plist

This should go in `postPatch`.
If you want to factor out the executable name, just add:
```nix
let
  executableName = "Caffeine";
in
stdenv.mkDerivation ...
```
and then interpolate it in `postPatch` and `installFiles`.
