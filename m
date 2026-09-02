From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] jetbrains.*: expose libdbm, general cleanups
Date: Wed, 02 Sep 2026 20:36:43 +0000
Message-ID: <553326.rc3918422006@nixpkgs.nixlore.dev>
In-Reply-To: <553326.patch.c9211d1b1fb6@nixpkgs.nixlore.dev>
References: <553326@nixpkgs.nixlore.dev> <553326.patch.c9211d1b1fb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553326#discussion_r3918422006
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix b/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
> @@ -51,6 +51,12 @@ in
>    product = "PyCharm Open Source";
>    productShort = "PyCharm";
>  
> +  buildInputs = [
> +    python3
> +    python3.pkgs.setuptools
> +    jetbrains.cythonDebugSpeedupsHook

Hooks (and anything that's only needed during the build, not linked for use at runtime) can usually go in `nativeBuildInputs` instead of `buildInputs`.

```suggestion
  ];
 
  nativeBuildInputs = [
    jetbrains.cythonDebugSpeedupsHook
```

(maybe also applies to python and setuptools?)
