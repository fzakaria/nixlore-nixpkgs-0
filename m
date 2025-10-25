From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_github-copilot-cli:_fix_build_by_switching_from?= =?utf-8?q?_buildNpmPackage_to_st=E2=80=A6?=
Date: Sat, 25 Oct 2025 21:40:05 +0000
Message-ID: <455605.rc2463046589@nixpkgs.nixlore.dev>
In-Reply-To: <455605.patch.c905d0aa952c@nixpkgs.nixlore.dev>
References: <455605@nixpkgs.nixlore.dev> <455605.patch.c905d0aa952c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455605#discussion_r2463046589
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-copilot-cli/package.nix b/pkgs/by-name/gi/github-copilot-cli/package.nix
> @@ -14,15 +17,25 @@ buildNpmPackage (finalAttrs: {
> [...]
> -  npmDepsHash = "sha256-WK6t3IW4uF+MDu7Y5GRinbm8iDcYB8RhJ15GE9VBcjQ=";
> +  nativeBuildInputs = [ makeBinaryWrapper ];
>  
> -  postPatch = ''
> -    cp ${./package-lock.json} package-lock.json
> -  '';
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;

Usually this goes after the installPhase and before the meta .
