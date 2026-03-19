From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devpi-server: 6.19.1 -> 6.19.2
Date: Thu, 19 Mar 2026 22:27:23 +0000
Message-ID: <501104.rc2963035221@nixpkgs.nixlore.dev>
In-Reply-To: <501104.patch.9b8a7dc8e30d@nixpkgs.nixlore.dev>
References: <501104@nixpkgs.nixlore.dev> <501104.patch.9b8a7dc8e30d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501104#discussion_r2963035221
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devpi-server/unwrapped.nix b/pkgs/by-name/de/devpi-server/unwrapped.nix
> @@ -83,10 +85,12 @@ buildPythonPackage (finalAttrs: {
>    ]
>    ++ passlib.optional-dependencies.argon2;
>  
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;

`doInstallCheck` is enabled in `buildPythonPackage` by default, so this is redundant.
