From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telepresence2: 2.27.3 -> 2.31.2
Date: Wed, 05 Aug 2026 19:03:51 +0000
Message-ID: <546282.rc3723267290@nixpkgs.nixlore.dev>
In-Reply-To: <546282.patch.27d54b78e2ca@nixpkgs.nixlore.dev>
References: <546282@nixpkgs.nixlore.dev> <546282.patch.27d54b78e2ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546282#discussion_r3723267290
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/telepresence2/package.nix b/pkgs/by-name/te/telepresence2/package.nix
> @@ -87,6 +63,13 @@ buildGoModule rec {
>      ldflags="$ldflags -X github.com/telepresenceio/telepresence/v2/pkg/version.HelmVersion=$HELM_VERSION"
>    '';
>  
> +  # cgofuse loads libfuse at runtime via dlopen with a bare soname, which
> +  # cannot be resolved on NixOS; point it at the store path instead
> +  postConfigure = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    substituteInPlace vendor/github.com/winfsp/cgofuse/fuse/host_cgo.go \
> +      --replace-fail '"libfuse.so.2"' '"${lib.getLib fuse}/lib/libfuse.so.2"'

Let's use fuse3, same in buildInputs. Also I guess mark this broken if stdenv.hostPlatform.isStatic?
