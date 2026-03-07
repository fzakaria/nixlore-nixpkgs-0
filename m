From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mactop: 2.0.5 -> 2.0.9
Date: Sat, 07 Mar 2026 20:44:01 +0000
Message-ID: <477686.rc2900489990@nixpkgs.nixlore.dev>
In-Reply-To: <477686.patch.6b7f1e9a25e6@nixpkgs.nixlore.dev>
References: <477686@nixpkgs.nixlore.dev> <477686.patch.6b7f1e9a25e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477686#discussion_r2900489990
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mactop/package.nix b/pkgs/by-name/ma/mactop/package.nix
> @@ -26,14 +26,20 @@ buildGoModule rec {
> [...]
>  
>    doInstallCheck = true;
> +  doCheck = false;
>    nativeInstallCheckInputs = [ versionCheckHook ];
>  
> +  versionCheckProgramArg = "--version";
> +
>    meta = {

```suggestion
  passthru.updateScript = nix-update-script { };

  meta = {
```
