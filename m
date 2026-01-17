From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add openziti's ziti and ziti-edge-tunnel programs
Date: Sat, 17 Jan 2026 01:52:28 +0000
Message-ID: <453502.rc2700532192@nixpkgs.nixlore.dev>
In-Reply-To: <453502.patch.3614333a2120@nixpkgs.nixlore.dev>
References: <453502@nixpkgs.nixlore.dev> <453502.patch.3614333a2120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453502#discussion_r2700532192
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/ziti/package.nix b/pkgs/by-name/zi/ziti/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/openziti/ziti/common/version.Version=v${finalAttrs.version}"
> +    "-X github.com/openziti/ziti/common/version.Revision=v${finalAttrs.version}"
> +  ];
> +

```suggestion
  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgramArg = "version";
```

Same here, we can add `versionCheckHook` to "test" the binary + version check after build pass.
