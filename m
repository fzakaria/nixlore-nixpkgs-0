From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] heroic{,-unwrapped}: modernize, add tests, cleanup
Date: Sun, 08 Nov 2026 23:00:19 +0000
Message-ID: <584805.rc4508164291@nixpkgs.nixlore.dev>
In-Reply-To: <584805.rc4508030136@nixpkgs.nixlore.dev>
References: <584805@nixpkgs.nixlore.dev> <584805.rc4508030136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584805#discussion_r4508164291
X-GitHub-Login: TomaSajt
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

Personally, I don't like electron apps having custom argv handling, because it usually makes our lives in We-wrap-everything-with-our-own-electron-Land much more painful: the real args start one position later when running as a wrapper, so unless upstream does some fancy logic, we usually have to patch it. And if that fancy logic is just checking isPackaged, then that doesn't work either, since we force it to be true.
I think there is an isDefaultApp property that is only set when we're wrapping with our own electron, and it explicitly doesn't respect FORCE_IS_PACKAGED.

idk, all I'm saying is that screw argv handling.
