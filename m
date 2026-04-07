From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutterPackages: refactor
Date: Tue, 07 Apr 2026 22:31:10 +0000
Message-ID: <500309.rc3048214260@nixpkgs.nixlore.dev>
In-Reply-To: <500309.rc3047754368@nixpkgs.nixlore.dev>
References: <500309@nixpkgs.nixlore.dev> <500309.rc3047754368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500309#discussion_r3048214260
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix b/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
> @@ -96,13 +89,11 @@ lib.extendMkDerivation {
>            }/bin/dart"
>  
>            export HOME="$NIX_BUILD_TOP"
> -          flutter config $flutterFlags --no-analytics &>/dev/null # mute first-run
> -          flutter config $flutterFlags --enable-linux-desktop >/dev/null
> +          # flutter config --no-analytics &>/dev/null # mute first-run

Sorry, this is because disabling analysis has already been handled in the patch file, and the command will fail. I have already removed that line in other pull requests.
