From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrefly: 0.44.2 -> 0.46.0
Date: Tue, 23 Dec 2025 20:31:22 +0000
Message-ID: <469349.rc2644206202@nixpkgs.nixlore.dev>
In-Reply-To: <469349.patch.734f354d9dba@nixpkgs.nixlore.dev>
References: <469349@nixpkgs.nixlore.dev> <469349.patch.734f354d9dba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469349#discussion_r2644206202
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyrefly/package.nix b/pkgs/by-name/py/pyrefly/package.nix
> @@ -8,36 +10,33 @@
> [...]
>    buildInputs = [ rust-jemalloc-sys ];
>  
>    nativeInstallCheckInputs = [ versionCheckHook ];
>    versionCheckProgramArg = "--version";
>    doInstallCheck = true;
>  
> +  patches = [
> +    (replaceVars ./fix-shebang.patch { bash = lib.getExe' bash "bash"; })

When getting the main executable for a package, this is preferred:
```suggestion
    (replaceVars ./fix-shebang.patch { bash = lib.getExe bash; })
```
