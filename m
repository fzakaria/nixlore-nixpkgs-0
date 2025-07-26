From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] egctl: init at 1.5.1
Date: Sat, 26 Jul 2025 16:49:06 +0000
Message-ID: <428636.rc2233098742@nixpkgs.nixlore.dev>
In-Reply-To: <428636.patch.2513c4b74a35@nixpkgs.nixlore.dev>
References: <428636@nixpkgs.nixlore.dev> <428636.patch.2513c4b74a35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428636#discussion_r2233098742
X-GitHub-Login: ethancedwards8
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

this should be replacing with the new `versionCheckHook` in `nativeInstallCheckInputs`
