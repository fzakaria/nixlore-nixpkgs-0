From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcap: fix cross-compilation from darwin
Date: Sun, 04 Jan 2026 05:45:23 +0000
Message-ID: <461685.rc2659424005@nixpkgs.nixlore.dev>
In-Reply-To: <461685.patch.72d8267198a7@nixpkgs.nixlore.dev>
References: <461685@nixpkgs.nixlore.dev> <461685.patch.72d8267198a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461685#discussion_r2659424005
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcap/package.nix b/pkgs/by-name/li/libcap/package.nix
> @@ -111,7 +110,7 @@ stdenv.mkDerivation rec {
>    strictDeps = true;
>  
>    disallowedReferences = lib.optionals withGo [
> -    pkgsBuildHost.go
> +    buildPackages.go

```suggestion
    pkgsBuildBuild.go
```

(`buildPackages` is actually the same as `pkgsBuildHost`. `pkgsBuildBuild` is what `depsBuildBuild` pulls from)
