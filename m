From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeShellApplication: add `runShellCheck` argument
Date: Sat, 13 Dec 2025 17:16:31 +0000
Message-ID: <470445.rc2616422314@nixpkgs.nixlore.dev>
In-Reply-To: <470445.rc2616397339@nixpkgs.nixlore.dev>
References: <470445@nixpkgs.nixlore.dev> <470445.rc2616397339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470445#discussion_r2616422314
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/lychee.nix b/pkgs/build-support/testers/lychee.nix
> @@ -58,8 +58,7 @@ let
>          online = writeShellApplication {
>            name = "run-lychee-online";
>            runtimeInputs = [ finalAttrs.passthru.lychee ];
> -          # Comment out to run shellcheck:
> -          checkPhase = "";
> +          runShellCheck = false;

Two checks are automatically done in that function: `shellcheck` and bash dry-run. You would want to turn off only the first one, as dry-run just checks for syntax errors. `shellcheck` is just a linter and can be annoying if you are packaging third-party scripts.

`doCheck = false` would suggest turning off both of those checks, not only the annoying linter
