From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Sat, 10 Jan 2026 19:35:10 +0000
Message-ID: <478575.rc2678924433@nixpkgs.nixlore.dev>
In-Reply-To: <478575.rc2678719125@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev> <478575.rc2678719125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#discussion_r2678924433
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/builder/default.nix b/pkgs/applications/editors/jetbrains/builder/default.nix
> @@ -6,82 +6,63 @@
> [...]
>  
> -  extraWrapperArgs =
> -    extraWrapperArgs
> -    ++ lib.optionals (stdenv.hostPlatform.isLinux && forceWayland) [
> -      ''--add-flags "\''${WAYLAND_DISPLAY:+-Dawt.toolkit.name=WLToolkit}"''
> -    ];
> +        tests = {
> +          plugins = callPackage ../plugins/tests.nix { ideName = finalAttrs.pname; };

Good idea! Didn't know that was a thing!
