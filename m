From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests: fix some tests
Date: Mon, 04 Aug 2025 16:12:20 +0000
Message-ID: <430864.rc2251954868@nixpkgs.nixlore.dev>
In-Reply-To: <430864.patch.3326fcd696a0@nixpkgs.nixlore.dev>
References: <430864@nixpkgs.nixlore.dev> <430864.patch.3326fcd696a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430864#discussion_r2251954868
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/buildFHSEnv/default.nix b/pkgs/test/buildFHSEnv/default.nix
> @@ -47,7 +47,11 @@ let
>        };
>        find_lib-in-FHS = "${find_libFHSEnv}/bin/${find_libFHSEnv.name}";
>      in
> -    runCommand "FHS-lib-test" { } ''
> +    runCommand "FHS-lib-test" {
> +      meta = {
> +        platforms = [ "x86_64-linux" ];

same here
