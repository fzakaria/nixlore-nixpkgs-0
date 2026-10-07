From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luacheck: add versionCheckHook
Date: Wed, 07 Oct 2026 06:28:14 +0000
Message-ID: <571109.rc4203777665@nixpkgs.nixlore.dev>
In-Reply-To: <571109.patch.ee574e15e23a@nixpkgs.nixlore.dev>
References: <571109@nixpkgs.nixlore.dev> <571109.patch.ee574e15e23a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571109#discussion_r4203777665
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -585,6 +585,15 @@ in
>        })
>      ];
>  
> +    nativeInstallCheckInputs = [ versionCheckHook ];
> +    doInstallCheck = true;
> +    versionCheckProgramArg = "--version";
> +    # $version carries the rockspec revision (1.2.0-1). Match the banner rather
> +    # than the bare version, which a startup traceback also prints in store paths.

quibble: delete the second sentence. 

LLMs love to add redundant comments. 
Comments should explain why, not what. The "what" is already obvious from the code.
