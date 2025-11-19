From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grpc-health-probe: Add versionCheckHook
Date: Wed, 19 Nov 2025 15:56:52 +0000
Message-ID: <461058.rc2542629347@nixpkgs.nixlore.dev>
In-Reply-To: <461058.rc2542401392@nixpkgs.nixlore.dev>
References: <461058@nixpkgs.nixlore.dev> <461058.rc2542401392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461058#discussion_r2542629347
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

Pushed up #463218 to have it check for `--version` first.
