From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dua: add shell completions
Date: Thu, 09 Jul 2026 10:26:49 +0000
Message-ID: <539871.rc3550829581@nixpkgs.nixlore.dev>
In-Reply-To: <539871.patch.f939fcebbafb@nixpkgs.nixlore.dev>
References: <539871@nixpkgs.nixlore.dev> <539871.patch.f939fcebbafb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539871#discussion_r3550829581
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dua/package.nix b/pkgs/by-name/du/dua/package.nix
> @@ -38,6 +39,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    nativeInstallCheckInputs = [ versionCheckHook ];
>    doInstallCheck = true;
>  
> +  nativeBuildInputs = [ installShellFiles ];
> +  postInstall = ''

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```

Otherwise this would break cross compilation
