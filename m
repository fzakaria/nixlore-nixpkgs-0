From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prs: fix sandbox build on darwin, modernize
Date: Sat, 08 Nov 2025 04:06:13 +0000
Message-ID: <456387.rc2506152803@nixpkgs.nixlore.dev>
In-Reply-To: <456387.rc2506081291@nixpkgs.nixlore.dev>
References: <456387@nixpkgs.nixlore.dev> <456387.rc2506081291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456387#discussion_r2506152803
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prs/package.nix b/pkgs/by-name/pr/prs/package.nix
> @@ -54,15 +56,23 @@ rustPlatform.buildRustPackage rec {
>      done
>    '';
>  
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;
> +  versionCheckProgramArg = "--version";

https://github.com/NixOS/nixpkgs/blob/5082a6ff9afb880bec2d1e915d5614f07a2aaf0a/doc/hooks/versionCheckHook.section.md?plain=1#L32-L33

I omitted `versionCheckProgram` as it defaults to `meta.mainProgram`.
However, I still see value in clarifying the exact command used for testing by specifying `versionCheckProgramArg`.
