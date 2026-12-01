From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gyroflow: fix Darwin build, improve meta
Date: Tue, 01 Dec 2026 21:52:41 +0000
Message-ID: <596107.rc4761533107@nixpkgs.nixlore.dev>
In-Reply-To: <596107.patch.26d7cbf848ad@nixpkgs.nixlore.dev>
References: <596107@nixpkgs.nixlore.dev> <596107.patch.26d7cbf848ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596107#discussion_r4761533107
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gy/gyroflow/package.nix b/pkgs/by-name/gy/gyroflow/package.nix
> @@ -150,6 +152,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    nativeInstallCheckInputs = [ versionCheckHook ];
>    versionCheckProgramArg = "--version";
> +  versionCheckKeepEnvironment = lib.optionalString stdenv.hostPlatform.isDarwin "HOME";
> +  # On Darwin, --version initializes settings and needs a home directory.
> +  preVersionCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    export HOME="$TMPDIR"

writableTmpDirAsHomeHook
