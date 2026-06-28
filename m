From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] civetweb: Add configurable build flags
Date: Sun, 28 Jun 2026 15:53:13 +0000
Message-ID: <534548.rc3488138972@nixpkgs.nixlore.dev>
In-Reply-To: <534548.patch.18805c92c362@nixpkgs.nixlore.dev>
References: <534548@nixpkgs.nixlore.dev> <534548.patch.18805c92c362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534548#discussion_r3488138972
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/civetweb/package.nix b/pkgs/by-name/ci/civetweb/package.nix
> @@ -32,11 +39,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "-I";
>  
>    nativeBuildInputs = [
>      cmake
>    ];
>  
> +  buildInputs = [ ] ++ lib.optional withZlib zlib;

```suggestion
  buildInputs = lib.optional withZlib zlib;
```
