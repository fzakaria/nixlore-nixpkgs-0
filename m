From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eternal-terminal: 7.0.0 -> 7.1.1
Date: Wed, 04 Nov 2026 21:51:36 +0000
Message-ID: <583310.rc4473800426@nixpkgs.nixlore.dev>
In-Reply-To: <583310.patch.98a99667c52b@nixpkgs.nixlore.dev>
References: <583310@nixpkgs.nixlore.dev> <583310.patch.98a99667c52b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583310#discussion_r4473800426
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/eternal-terminal/package.nix b/pkgs/by-name/et/eternal-terminal/package.nix
> @@ -56,8 +55,25 @@ stdenv.mkDerivation (finalAttrs: {
>    doInstallCheck = true;
>  
>    nativeInstallCheckInputs = [ versionCheckHook ];
> +  preCheck = ''
> +    etTestTmpDir="$TMPDIR/et-test"

> The check phase also provides private temporary, home, config, cache, and runtime directories. 

Consider using `writableTmpDirAsHomeHook` in `nativeCheckInputs`, that should simplify this setup.
