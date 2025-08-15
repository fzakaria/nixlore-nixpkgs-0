From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scmpuff: 0.5.0 -> 0.6.0, some quality-of-life changes
Date: Fri, 15 Aug 2025 07:22:49 +0000
Message-ID: <433801.rc2278447493@nixpkgs.nixlore.dev>
In-Reply-To: <433801.patch.e5c971ca68d4@nixpkgs.nixlore.dev>
References: <433801@nixpkgs.nixlore.dev> <433801.patch.e5c971ca68d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433801#discussion_r2278447493
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scmpuff/package.nix b/pkgs/by-name/sc/scmpuff/package.nix
> @@ -25,10 +24,9 @@ buildGoModule rec {
> [...]
>  
> -  passthru.tests.version = testers.testVersion {
> -    package = scmpuff;
> -    command = "scmpuff version";
> -  };
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "version";

Why would `versionCheckHook` be preferred over a passthru test? Certainly a passthru test is better for cross-compilation.
