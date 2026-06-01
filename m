From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages.cudnn-frontend: 1.16.0 -> 1.24.0
Date: Mon, 01 Jun 2026 11:52:50 +0000
Message-ID: <526689.rc3333887592@nixpkgs.nixlore.dev>
In-Reply-To: <526689@nixpkgs.nixlore.dev>
References: <526689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526689#discussion_r3333887592
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nvidia-cudnn-frontend/use-system-dlpack.patch b/pkgs/development/python-modules/nvidia-cudnn-frontend/use-system-dlpack.patch
> @@ -0,0 +1,10 @@
> +--- a/setup.py
> ++++ b/setup.py
> +@@ -40,6 +40,7 @@
> +             # All these are handled by pip
> +             f"-DCMAKE_LIBRARY_OUTPUT_DIRECTORY={extdir}{os.sep}",
> +             f"-DCUDNN_FRONTEND_KEEP_PYBINDS_IN_BINARY_DIR=OFF",
> ++            f"-DCUDNN_FRONTEND_USE_SYSTEM_DLPACK=ON",

Here too, we could use `substituteInPlace`.
