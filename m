From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifly: init at 0.9.2
Date: Wed, 08 Jul 2026 19:33:24 +0000
Message-ID: <538936.rc3546751060@nixpkgs.nixlore.dev>
In-Reply-To: <538936.patch.655986c7e59b@nixpkgs.nixlore.dev>
References: <538936@nixpkgs.nixlore.dev> <538936.patch.655986c7e59b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538936#discussion_r3546751060
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unifly/package.nix b/pkgs/by-name/un/unifly/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  cargoHash = "sha256-4nLfMzlN5KQK3JvmoHbktI/tyc3aaI78Oa5RtQN4xLo=";
> +
> +  doCheck = false;
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  postInstall = ''

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
