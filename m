From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-npu-driver: fix validation driver discovery
Date: Mon, 26 Oct 2026 16:55:35 +0000
Message-ID: <579299.rc4380062361@nixpkgs.nixlore.dev>
In-Reply-To: <579299.patch.51b1f43b8d8c@nixpkgs.nixlore.dev>
References: <579299@nixpkgs.nixlore.dev> <579299.patch.51b1f43b8d8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579299#discussion_r4380062361
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-npu-driver/package.nix b/pkgs/by-name/in/intel-npu-driver/package.nix
> @@ -73,6 +75,12 @@ stdenv.mkDerivation rec {
>      cmake --install . --component fw-npu
>    '';
>  
> +  postFixup = ''
> +    for binary in "$validation"/bin/*; do
> +      wrapProgram "$binary" --prefix LD_LIBRARY_PATH : "$out/lib"

You should prefer using patchelf (ie. setting RUNPATH) for fixing up library paths.
