From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grpc-health-probe: Add versionCheckHook
Date: Wed, 19 Nov 2025 15:43:29 +0000
Message-ID: <461058.rc2542577837@nixpkgs.nixlore.dev>
In-Reply-To: <461058.rc2542401392@nixpkgs.nixlore.dev>
References: <461058@nixpkgs.nixlore.dev> <461058.rc2542401392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461058#discussion_r2542577837
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grpc-health-probe/package.nix b/pkgs/by-name/gr/grpc-health-probe/package.nix
> @@ -2,26 +2,43 @@
> [...]
>  
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;
> +  versionCheckProgramArg = "--version";
> +
>    meta = with lib; {

What exactly should I remove? I've just tested it and if `doInstallCheck` isn't there - the hook isn't ran and without the arg it needlessly runs `--help` which is OK for a single package but probably not when scaled across all of `nixpkgs`.
