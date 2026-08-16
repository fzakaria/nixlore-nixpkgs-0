From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDartApplication: rm passAsFile
Date: Sun, 16 Aug 2026 17:21:57 +0000
Message-ID: <553331.rc3792331210@nixpkgs.nixlore.dev>
In-Reply-To: <553331.rc3792239669@nixpkgs.nixlore.dev>
References: <553331@nixpkgs.nixlore.dev> <553331.rc3792239669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553331#discussion_r3792331210
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dart/build-dart-application/default.nix b/pkgs/build-support/dart/build-dart-application/default.nix
> @@ -201,7 +201,10 @@ lib.extendMkDerivation {
>        # runs instead of the expected program. Don't strip if it's an exe output.
>        dontStrip = args.dontStrip or (dartOutputType == "exe");
>  
> -      passAsFile = [ "pubspecLockFile" ];
> +      env = {
> +        pubspecLockFilePath = writeText "pubspec.lock" (builtins.toJSON pubspecLockFile);

Follow conventions and general standards. If you believe no modifications are necessary, please use Flutter to run a test.
