From: "wrbbz" <wrbbz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telepresence2: 2.27.3 -> 2.31.2
Date: Mon, 10 Aug 2026 11:57:01 +0000
Message-ID: <546282.rc3749238172@nixpkgs.nixlore.dev>
In-Reply-To: <546282.rc3723267290@nixpkgs.nixlore.dev>
References: <546282@nixpkgs.nixlore.dev> <546282.rc3723267290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546282#discussion_r3749238172
X-GitHub-Login: wrbbz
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

I've switched telepresence to fuse3 (however, the upstream itself is using v2. But it should not break anything. At least, the build process is successful). Also, as you suggested, I've marked static hosts as broken
