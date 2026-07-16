From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python314Packages.flash-attn: remove psutil from setup_requires as we do not require it because we set MAX_JOBS
Date: Thu, 16 Jul 2026 14:39:06 +0000
Message-ID: <542603.rc3596398103@nixpkgs.nixlore.dev>
In-Reply-To: <542603.patch.769c438adb12@nixpkgs.nixlore.dev>
References: <542603@nixpkgs.nixlore.dev> <542603.patch.769c438adb12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542603#discussion_r3596398103
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flash-attn/default.nix b/pkgs/development/python-modules/flash-attn/default.nix
> @@ -27,125 +27,129 @@
> [...]
> +  preCheck = ''
> +    rm -rf flash_attn
> +  '';
> +
> +  # Tests require access to a physical GPU
> +  doCheck = false;
> +
> +  passthru.gpuCheck = finalAttrs.finalPackage.overridePythonAttrs {

I thought that `finalAttrs.finalPackage` didn't support `overridePythonAttrs`. TIL!
