From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-utils.buildVscode{,Marketplace}Extension: add drv arg `defaultConfig` for setting the default value of a extension config to a package's `meta.mainProgram` or arbitary value
Date: Thu, 26 Nov 2026 17:12:50 +0000
Message-ID: <514753.rc4711549498@nixpkgs.nixlore.dev>
In-Reply-To: <514753.rc4710352440@nixpkgs.nixlore.dev>
References: <514753@nixpkgs.nixlore.dev> <514753.rc4710352440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514753#discussion_r4711549498
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
> @@ -87,6 +88,34 @@ let
> [...]
> +              {
> +                package,
> +                extraJqExpr ? "",
> +              }:
> +              # https://code.visualstudio.com/api/references/contribution-points
> +              ''
> +                .contributes."configuration.properties"."${executableConfigKey}"${extraJqExpr}.default = "${
> +                  if lib.isDerivation package then lib.getExe package else package

They could manually provide the store path like `lib.getExe' pkgs.coreutils "ls" ` as the value of `package` like https://github.com/NixOS/nixpkgs/blob/169a663ede0c78f22c2b7a730fe1c85d1c24a7ad/pkgs/applications/editors/vscode/extensions/eugleo.magic-racket/default.nix#L16
