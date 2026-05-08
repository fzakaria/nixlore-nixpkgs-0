From: "username-generic" <username-generic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: add shell completions
Date: Fri, 08 May 2026 08:25:52 +0000
Message-ID: <509723.rc3207392721@nixpkgs.nixlore.dev>
In-Reply-To: <509723.rc3204955248@nixpkgs.nixlore.dev>
References: <509723@nixpkgs.nixlore.dev> <509723.rc3204955248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509723#discussion_r3207392721
X-GitHub-Login: username-generic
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

> This should not be in installCheckPhase but postInstall probably.

Sounds fair.

> Also the flutter execution should be guarded behind lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform)

The execution wasn't guarded for the prior `installCheckPhase` steps either, so if such a change is necessary, I think it would be better to introduce it in a separate package-wide PR. That way, this PR's changes would stay consistent and in-scope.
