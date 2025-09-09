From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lazyjj: cleanup, 0.5.0 -> 0.6.0
Date: Tue, 09 Sep 2025 21:42:18 +0000
Message-ID: <441579.rc2334882505@nixpkgs.nixlore.dev>
In-Reply-To: <441579.patch.165dbafc0d1b@nixpkgs.nixlore.dev>
References: <441579@nixpkgs.nixlore.dev> <441579.patch.165dbafc0d1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441579#discussion_r2334882505
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazyjj/package.nix b/pkgs/by-name/la/lazyjj/package.nix
> @@ -1,41 +1,51 @@
> [...]
> -
> -  passthru.tests.version = testers.testVersion { package = lazyjj; };
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgramArg = "--version";
> +  # TODO: re-enable when updating to the next stable version
> +  doInstallCheck = false;

so the tests don't pass, even after switching to the pre-release rev? :/
