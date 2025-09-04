From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: fix darwin build
Date: Thu, 04 Sep 2025 12:18:04 +0000
Message-ID: <439995.rc2321894509@nixpkgs.nixlore.dev>
In-Reply-To: <439995.rc2320825128@nixpkgs.nixlore.dev>
References: <439995@nixpkgs.nixlore.dev> <439995.rc2320825128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439995#discussion_r2321894509
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
> @@ -162,7 +163,11 @@ buildGoModule rec {
> [...]
>  
>    doInstallCheck = true;
> -  nativeInstallCheckInputs = [ versionCheckHook ];
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +    writableTmpDirAsHomeHook
> +  ];
> +  versionCheckKeepEnvironment = [ "HOME" ];

The hook overrides that variable specifically , I don't understand why one would need to specify it explicitly here too... But no worries it's not a big deal, as soon as I get the chance to test on darwin I'll do it.
