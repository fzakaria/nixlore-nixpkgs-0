From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terragrunt-atlantis-config: init at 1.21.1
Date: Wed, 10 Dec 2025 11:50:31 +0000
Message-ID: <469229.rc2606357519@nixpkgs.nixlore.dev>
In-Reply-To: <469229.patch.83ffe6a48aa1@nixpkgs.nixlore.dev>
References: <469229@nixpkgs.nixlore.dev> <469229.patch.83ffe6a48aa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469229#discussion_r2606357519
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terragrunt-atlantis-config/package.nix b/pkgs/by-name/te/terragrunt-atlantis-config/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  doCheck = false; # requires network access
> +
> +  ldflags = [
> +    "-X main.VERSION=${finalAttrs.version}"
> +  ];
> +
> +  doInstallCheck = true;

```suggestion

  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgramArg = "version";
  doInstallCheck = true;
```
These should be together for readability
