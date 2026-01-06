From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aztfexport: init at 0.18.0
Date: Tue, 06 Jan 2026 08:59:51 +0000
Message-ID: <477376.rc2664176297@nixpkgs.nixlore.dev>
In-Reply-To: <477376.patch.debfea145cc0@nixpkgs.nixlore.dev>
References: <477376@nixpkgs.nixlore.dev> <477376.patch.debfea145cc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477376#discussion_r2664176297
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/aztfexport/package.nix b/pkgs/by-name/az/aztfexport/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Azure";
> +    repo = "aztfexport";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-j6WdQvbxmHOMEfCvnFDxr9ZNOZg0BIOC6u1nw+n3hA0=";
> +  };
> +
> +  vendorHash = "sha256-qb4/sUjtfw/USITTLSuB2fXWR2mAuAcvbawrNA/ilRo=";

```suggestion
  vendorHash = "sha256-qb4/sUjtfw/USITTLSuB2fXWR2mAuAcvbawrNA/ilRo=";
  
  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  doInstallCheck = true;
```
Have you tried adding this?
