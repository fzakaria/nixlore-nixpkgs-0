From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bottom: use `writableTmpDirAsHomeHook`
Date: Sun, 16 Nov 2025 17:47:59 +0000
Message-ID: <462295.rc2532120170@nixpkgs.nixlore.dev>
In-Reply-To: <462295.rc2532114383@nixpkgs.nixlore.dev>
References: <462295@nixpkgs.nixlore.dev> <462295.rc2532114383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462295#discussion_r2532120170
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bottom/package.nix b/pkgs/by-name/bo/bottom/package.nix
> @@ -35,24 +40,20 @@ rustPlatform.buildRustPackage rec {
> [...]
>    nativeInstallCheckInputs = [
>      versionCheckHook
> +    writableTmpDirAsHomeHook
>    ];
>    versionCheckProgram = "${placeholder "out"}/bin/btm";
> -
> -  BTM_GENERATE = true;
> +  versionCheckProgramArg = "--version";

First it tries `--help`, I added this to avoid trying `--help` :)
