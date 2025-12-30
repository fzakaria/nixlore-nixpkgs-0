From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alice-tools: move to by-name, modernize
Date: Tue, 30 Dec 2025 12:11:01 +0000
Message-ID: <474910.rc2652876056@nixpkgs.nixlore.dev>
In-Reply-To: <474910.rc2651097923@nixpkgs.nixlore.dev>
References: <474910@nixpkgs.nixlore.dev> <474910.rc2651097923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474910#discussion_r2652876056
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alice-tools/package.nix b/pkgs/by-name/al/alice-tools/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgramArg = "--version";
> +  doInstallCheck = true;

https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md#the-check-phase-ssec-check-phase

says it's highly recommended to use `versionCheckHook` when there is no checkphase.

I don't see why a program would offer a `--version` flag and fail to keep it up to date.
