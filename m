From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: fix darwin build
Date: Thu, 04 Sep 2025 04:54:34 +0000
Message-ID: <439995.rc2320825128@nixpkgs.nixlore.dev>
In-Reply-To: <439995.patch.b37c9c5bee19@nixpkgs.nixlore.dev>
References: <439995@nixpkgs.nixlore.dev> <439995.patch.b37c9c5bee19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439995#discussion_r2320825128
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

Is this really needed ? Because the purpose of writableTmpDirAsHomeHook is to precisely modify the HOME env. variable.
