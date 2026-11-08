From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] heroic{,-unwrapped}: modernize, add tests, cleanup
Date: Sun, 08 Nov 2026 23:04:54 +0000
Message-ID: <584805.rc4508178388@nixpkgs.nixlore.dev>
In-Reply-To: <584805.rc4508030136@nixpkgs.nixlore.dev>
References: <584805@nixpkgs.nixlore.dev> <584805.rc4508030136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584805#discussion_r4508178388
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

Thanks for your input. My thinking was that we basically want to have a version check on everything in nixpkgs, but if Electron makes it difficult it's probably not worth the maintenance burden for the weird stuff we do in nixpkgs.
