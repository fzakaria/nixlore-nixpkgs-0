From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _cuda.lib.allowUnfreeCudaPredicate: handle compound licenses
Date: Sun, 09 Aug 2026 18:28:22 +0000
Message-ID: <550208.rc3744798123@nixpkgs.nixlore.dev>
In-Reply-To: <550208.patch.b644b7e50a50@nixpkgs.nixlore.dev>
References: <550208@nixpkgs.nixlore.dev> <550208.patch.b644b7e50a50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550208#discussion_r3744798123
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/lib/cuda.nix b/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
> @@ -115,13 +115,24 @@
>    */
>    allowUnfreeCudaPredicate =
>      let
> -      cudaLicenseNames = [
> -        lib.licenses.nvidiaCuda.shortName

Found the next bug with this: shortName matches nvidiaCudaRedist and nvidiaCuda.
