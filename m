From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] egctl: init at 1.5.1
Date: Sat, 26 Jul 2025 17:07:32 +0000
Message-ID: <428636.rc2233105339@nixpkgs.nixlore.dev>
In-Reply-To: <428636.rc2233098742@nixpkgs.nixlore.dev>
References: <428636@nixpkgs.nixlore.dev> <428636.rc2233098742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428636#discussion_r2233105339
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eg/egctl/package.nix b/pkgs/by-name/eg/egctl/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  passthru.tests = {
> +    version = testers.testVersion {
> +      package = egctl;
> +      command = "egctl version --remote=false";
> +      version = "v${finalAttrs.version}";
> +    };
> +  };

`versionCheckHook`'s `versionCheckProgramArg` only supports one argument, and we need to pass two (`version`, `--remote=false`)

https://github.com/NixOS/nixpkgs/blob/f63f8b23735412ce757a6677ee9bfa5f4ef0675c/pkgs/by-name/ve/versionCheckHook/hook.sh#L2

What should we do in this case? Keep the old `testVersion`? Or not have any version check?
