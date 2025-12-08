From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stc-cli: add -version
Date: Mon, 08 Dec 2025 09:07:59 +0000
Message-ID: <468909.rc2597706696@nixpkgs.nixlore.dev>
In-Reply-To: <468909.patch.34dd0d96a591@nixpkgs.nixlore.dev>
References: <468909@nixpkgs.nixlore.dev> <468909.patch.34dd0d96a591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468909#discussion_r2597706696
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stc-cli/package.nix b/pkgs/by-name/st/stc-cli/package.nix
> @@ -15,6 +15,8 @@ buildGoModule rec {
>      sha256 = "sha256-ftlq7vrnTb4N2bqwiF9gtRj7hZlo6PTUMb/bk2hn/cU=";
>    };
>  
> +  ldflags = [ "-X main.GitTag=${version}" ];
> +
>    vendorHash = "sha256-qLpWXikTr+vB2bIw2EqnoJ0uOxUc/qc6SdGEJQXwmTQ=";

```suggestion
  vendorHash = "sha256-qLpWXikTr+vB2bIw2EqnoJ0uOxUc/qc6SdGEJQXwmTQ=";
  
  doInstallCheck = true;
  
  nativeInstallCheckInputs = [ versionCheckHook ];
  
  versionCheckProgramArg = "-version";
```
