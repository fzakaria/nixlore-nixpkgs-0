From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scmpuff: 0.5.0 -> 0.6.0, some quality-of-life changes
Date: Fri, 15 Aug 2025 15:37:19 +0000
Message-ID: <433801.rc2279302152@nixpkgs.nixlore.dev>
In-Reply-To: <433801.rc2278447493@nixpkgs.nixlore.dev>
References: <433801@nixpkgs.nixlore.dev> <433801.rc2278447493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433801#discussion_r2279302152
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

I can't tell which is preferred or why. You don't have a strong reason to change it, apparently. I thought you maybe had, that's why I was asking.

I don't really care which way it is.
