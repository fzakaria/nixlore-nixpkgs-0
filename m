From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] onnxruntime: add support for openvino execution provider
Date: Wed, 03 Jun 2026 20:04:21 +0000
Message-ID: <457745.rc3351524427@nixpkgs.nixlore.dev>
In-Reply-To: <457745.rc2704625750@nixpkgs.nixlore.dev>
References: <457745@nixpkgs.nixlore.dev> <457745.rc2704625750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457745#discussion_r3351524427
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
> @@ -174,16 +178,19 @@ stdenv.mkDerivation rec {
> [...]
> +    mv $lib/lib/python* $python/lib/
>    '';
>  
>    postFixup = ''
>      # Link to OpenCL
>      find $out -type f \( -name '*.so' -or -name '*.so.*' \) | while read lib; do
>        addDriverRunpath "$lib"
>      done

better late than never: #527714
