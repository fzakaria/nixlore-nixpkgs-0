From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] statix: use molybdenumsoftware fork
Date: Sun, 03 May 2026 11:55:04 +0000
Message-ID: <516044.rc3178069980@nixpkgs.nixlore.dev>
In-Reply-To: <516044.patch.17ae63697dd9@nixpkgs.nixlore.dev>
References: <516044@nixpkgs.nixlore.dev> <516044.patch.17ae63697dd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516044#discussion_r3178069980
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/statix/package.nix b/pkgs/by-name/st/statix/package.nix
> @@ -3,44 +3,35 @@
> [...]
> -  doInstallCheck = true;
> -  nativeInstallCheckInputs = [ versionCheckHook ];
> -  versionCheckProgramArg = "--version";
> -
> -  passthru.updateScript = nix-update-script { };
> +  passthru.updateScript = unstableGitUpdater {
> +    branch = "master";
> +  };

Nowadays, you should use

```suggestion
  passthru.updateScript = nix-update-script {
    version = "branch";
  };
```
