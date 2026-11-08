From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] heroic{,-unwrapped}: modernize, add tests, cleanup
Date: Sun, 08 Nov 2026 22:51:09 +0000
Message-ID: <584805.rc4508134764@nixpkgs.nixlore.dev>
In-Reply-To: <584805.rc4508030136@nixpkgs.nixlore.dev>
References: <584805@nixpkgs.nixlore.dev> <584805.rc4508030136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584805#discussion_r4508134764
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heroic-unwrapped/package.nix b/pkgs/by-name/he/heroic-unwrapped/package.nix
> @@ -51,97 +71,122 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  # Heroic has no --version flag, so read the version from the packaged app instead.
> +  versionCheckProgram = lib.getExe electron;
> +  versionCheckProgramArg = "--eval=console.log(require('${placeholder "out"}/share/heroic/resources/app.asar/package.json').version)";
> +  versionCheckKeepEnvironment = "ELECTRON_RUN_AS_NODE";
> +  preVersionCheck = "export ELECTRON_RUN_AS_NODE=1";

Somehow _completely_ missed this file exists. I've dropped the commit and will suggest a `--version` flag upstream.
