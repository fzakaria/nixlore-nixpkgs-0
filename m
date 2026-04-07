From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutterPackages: refactor
Date: Tue, 07 Apr 2026 22:43:45 +0000
Message-ID: <500309.rc3048263246@nixpkgs.nixlore.dev>
In-Reply-To: <500309.rc3047740190@nixpkgs.nixlore.dev>
References: <500309@nixpkgs.nixlore.dev> <500309.rc3047740190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500309#discussion_r3048263246
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dart/build-dart-application/default.nix b/pkgs/build-support/dart/build-dart-application/default.nix
> @@ -194,16 +194,10 @@ lib.extendMkDerivation {
> [...]
> -      '';
> -
>        # When stripping, it seems some ELF information is lost and the dart VM cli
>        # runs instead of the expected program. Don't strip if it's an exe output.
>        dontStrip = args.dontStrip or (dartOutputType == "exe");
>  
> -      passAsFile = [ "pubspecLockFile" ];
> -

Perhaps the code should be fixed. Remove this because `passAsFile` cannot be used with `__structuredAttrs`, and `pubspec.lock` should be a YAML file.
