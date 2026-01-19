From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] onnxruntime: add support for openvino execution provider
Date: Mon, 19 Jan 2026 12:37:30 +0000
Message-ID: <457745.rc2704609185@nixpkgs.nixlore.dev>
In-Reply-To: <457745.patch.e6a3d1551045@nixpkgs.nixlore.dev>
References: <457745@nixpkgs.nixlore.dev> <457745.patch.e6a3d1551045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457745#discussion_r2704609185
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
> @@ -174,16 +178,19 @@ stdenv.mkDerivation rec {
> [...]
>      # Link to OpenCL
>      find $out -type f \( -name '*.so' -or -name '*.so.*' \) | while read lib; do
>        addDriverRunpath "$lib"
>      done
> +
> +    substituteInPlace $dev/lib/pkgconfig/openvino.pc \
> +      --replace-fail "include_prefix=\''${prefix}/" "include_prefix=" \
> +      --replace-fail "exec_prefix=\''${prefix}/" "exec_prefix="}

Pretty sure this is a typo
```suggestion
      --replace-fail "exec_prefix=\''${prefix}/" "exec_prefix="
```
