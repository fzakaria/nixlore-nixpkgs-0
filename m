From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] impactor: fix darwin build
Date: Sun, 29 Nov 2026 11:00:05 +0000
Message-ID: <588389.rc4731104296@nixpkgs.nixlore.dev>
In-Reply-To: <588389.patch.dbbb87d2502f@nixpkgs.nixlore.dev>
References: <588389@nixpkgs.nixlore.dev> <588389.patch.dbbb87d2502f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588389#discussion_r4731104296
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/impactor/package.nix b/pkgs/by-name/im/impactor/package.nix
> @@ -68,8 +75,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>          chmod +x dist/Impactor.app/Contents/MacOS/Impactor
>          strip dist/Impactor.app/Contents/MacOS/Impactor
>  
> -        /usr/libexec/PlistBuddy -c "Set :CFBundleShortVersionString ${finalAttrs.version}" dist/Impactor.app/Contents/Info.plist
> -        /usr/libexec/PlistBuddy -c "Set :CFBundleVersion ${finalAttrs.version}" dist/Impactor.app/Contents/Info.plist
> +        ${lib.getExe' re-plistbuddy "PlistBuddy"} -c "Set :CFBundleShortVersionString ${finalAttrs.version}" dist/Impactor.app/Contents/Info.plist

Put in `nativeBuildInputs` and call the executable directly here.
