From: "jcekstrom" <jcekstrom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tsduck: 3.40-4165 -> 3.41-4299
Date: Mon, 11 Aug 2025 18:09:06 +0000
Message-ID: <432115.rc2267602424@nixpkgs.nixlore.dev>
In-Reply-To: <432115.patch.7d7691eb2ab9@nixpkgs.nixlore.dev>
References: <432115@nixpkgs.nixlore.dev> <432115.patch.7d7691eb2ab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432115#discussion_r2267602424
X-GitHub-Login: jcekstrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tsduck/package.nix b/pkgs/by-name/ts/tsduck/package.nix
> @@ -67,13 +67,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
>  
>    # remove tests which break the sandbox
>    patches = [ ./tests.patch ];
>    checkTarget = "test";
>    doCheck = true;
> -  doInstallCheck = true;
> +  doInstallCheck = false;

Set this to "false" because in the build it said this step was "skipped" because a target was not set.
