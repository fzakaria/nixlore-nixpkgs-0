From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apple-sdk: clean up and improve compatibility with Swift
Date: Mon, 22 Sep 2025 01:22:56 +0000
Message-ID: <445094.rc2366498005@nixpkgs.nixlore.dev>
In-Reply-To: <445094.rc2366472688@nixpkgs.nixlore.dev>
References: <445094@nixpkgs.nixlore.dev> <445094.rc2366472688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445094#discussion_r2366498005
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/package.nix b/pkgs/by-name/ap/apple-sdk/package.nix
> @@ -90,6 +90,11 @@ stdenvNoCC.mkDerivation (
>          ln -s "${sdkName}" "$sdkpath/MacOSX${sdkMajor}.sdk"
>          ln -s "${sdkName}" "$sdkpath/MacOSX.sdk"
>  
> +        # Swift adds these locations to its search paths. Avoid spurious warnings by making sure they exist.
> +        mkdir -p "$platformPath/Developer/Library/Frameworks"
> +        mkdir -p "$platformPath/Developer/Library/PrivateFrameworks"
> +        mkdir -p "$platformPath/Developer/usr/lib"

I wouldn’t expect it to print those paths. It should only print `$DEVELOPER_DIR`.
