From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: add shell completions
Date: Thu, 07 May 2026 22:00:57 +0000
Message-ID: <509723.rc3204955248@nixpkgs.nixlore.dev>
In-Reply-To: <509723.patch.9c3db7cffbc4@nixpkgs.nixlore.dev>
References: <509723@nixpkgs.nixlore.dev> <509723.patch.9c3db7cffbc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509723#discussion_r3204955248
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
> @@ -171,6 +173,10 @@ let
>        $out/bin/flutter config --android-sdk $HOME
>        $out/bin/flutter --version | fgrep --quiet '${builtins.substring 0 10 engineVersion}'
>  
> +      $out/bin/flutter bash-completion "$TMPDIR/flutter.bash"
> +      installShellCompletion --bash "$TMPDIR/flutter.bash"
> +      installShellCompletion --zsh "$TMPDIR/flutter.bash"

This should not be in installCheckPhase but postInstall probably.

Also the flutter execution should be guarded behind `lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform)`
