From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroclaw: include zerocode terminal interface
Date: Wed, 16 Sep 2026 09:01:59 +0000
Message-ID: <563820.rc4024274462@nixpkgs.nixlore.dev>
In-Reply-To: <563820.patch.5d6eee547a59@nixpkgs.nixlore.dev>
References: <563820@nixpkgs.nixlore.dev> <563820.patch.5d6eee547a59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563820#discussion_r4024274462
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zeroclaw/package.nix b/pkgs/by-name/ze/zeroclaw/package.nix
> @@ -84,12 +98,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    doInstallCheck = true;
>    nativeInstallCheckInputs = [ versionCheckHook ];
>  
>    passthru.updateScript = nix-update-script { };
> +  passthru.tests.zerocode-version = testers.testVersion {
> +    package = finalAttrs.finalPackage;
> +    command = "zerocode --version";
> +  };

Don't use this, use `versionCheckHook`.
