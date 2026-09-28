From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuios: 0.7.0 -> 0.8.1
Date: Mon, 28 Sep 2026 16:07:50 +0000
Message-ID: <567868.rc4124396543@nixpkgs.nixlore.dev>
In-Reply-To: <567868.rc4123990024@nixpkgs.nixlore.dev>
References: <567868@nixpkgs.nixlore.dev> <567868.rc4123990024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567868#discussion_r4124396543
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuios/package.nix b/pkgs/by-name/tu/tuios/package.nix
> @@ -30,12 +30,25 @@ buildGoModule (finalAttrs: {
> [...]
>  
> +  checkFlags =
> +    let
> +      skippedTests = [
> +        "TestCheckTransferShapeRefusesWhatBundleWorktreeCannotSend" # needs a repo
> +      ];
> +    in
> +    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];

Would we rather skip one test, or depend on git (and rebuild when its chain changes) ? I'd skip the test personally. Maybe @kpbaks has a thought, as the maintainer.
