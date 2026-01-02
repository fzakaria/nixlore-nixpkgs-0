From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcosmicAppHook: fix eval on cross
Date: Fri, 02 Jan 2026 20:50:10 +0000
Message-ID: <476334.rc2658381775@nixpkgs.nixlore.dev>
In-Reply-To: <476334.rc2658300931@nixpkgs.nixlore.dev>
References: <476334@nixpkgs.nixlore.dev> <476334.rc2658300931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476334#discussion_r2658381775
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcosmicAppHook/package.nix b/pkgs/by-name/li/libcosmicAppHook/package.nix
> @@ -57,7 +57,7 @@ makeSetupHook {
>        lib.makeSearchPath "share" (
>          lib.optionals includeSettings [ fallbackThemes ] ++ [ targetPackages.cosmic-icons or cosmic-icons ]
>        );
> -    cargoLinkerVar = targetPackages.stdenv.hostPlatform.rust.cargoEnvVarTarget;
> +    cargoLinkerVar = (targetPackages.stdenv.hostPlatform or stdenv.hostPlatform).rust.cargoEnvVarTarget;

That does seem like a better idea.  I switched the PR to do that, and verified that eval doesn't change on linux.
