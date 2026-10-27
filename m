From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages.nvimgcodec, cudaPackages.dali, python3Packages.nvidia-dali: init at 0.9.0, 2.4.0, 2.4.0
Date: Tue, 27 Oct 2026 23:37:44 +0000
Message-ID: <577197.rc4395390414@nixpkgs.nixlore.dev>
In-Reply-To: <577197.patch.30a3a5c4180e@nixpkgs.nixlore.dev>
References: <577197@nixpkgs.nixlore.dev> <577197.patch.30a3a5c4180e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577197#discussion_r4395390414
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nvidia-dali/default.nix b/pkgs/development/python-modules/nvidia-dali/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  # Name the distribution nvidia-dali instead of nvidia-dali-cuda<CUDA major>0, since Nixpkgs selects the CUDA version
> +  # with cudaPackages, and drop the requirements on the nvImageCodec and nvCOMP wheels: DALI loads both with dlopen, and
> +  # cudaPackages.dali has them in its runpath.
> +  postPatch = ''
> +    substituteInPlace dali/python/setup.py.in \
> +      --replace-fail "name='nvidia-dali@DALI_FLAVOR_MINUS@-cuda@CUDA_VERSION_SHORT_DIGIT_ONLY@'" "name='nvidia-dali'" \

```suggestion
      --replace-fail \
        "name='nvidia-dali@DALI_FLAVOR_MINUS@-cuda@CUDA_VERSION_SHORT_DIGIT_ONLY@'" \
        "name='nvidia-dali'" \
```
turbo mega nit.
