From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudfoundry-cli: Update `ldflags` to fix corrupted version
Date: Thu, 24 Sep 2026 10:59:55 +0000
Message-ID: <565862.rc4092811913@nixpkgs.nixlore.dev>
In-Reply-To: <565862.patch.f584225bea57@nixpkgs.nixlore.dev>
References: <565862@nixpkgs.nixlore.dev> <565862.patch.f584225bea57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565862#discussion_r4092811913
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudfoundry-cli/package.nix b/pkgs/by-name/cl/cloudfoundry-cli/package.nix
> @@ -32,15 +33,22 @@ buildGoModule (finalAttrs: {
> [...]
>      mv "$out/bin/cli" "$out/bin/cf"
>      installShellCompletion --bash $bashCompletionScript
>    '';
>  
> +  doInstallCheck = true;
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook

```suggestion
    versionCheckHook
    writableTmpDirAsHomeHook
```
