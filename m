From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.aotriton: 0.9.2b -> 0.10b
Date: Wed, 03 Sep 2025 19:09:40 +0000
Message-ID: <439056.rc2319937276@nixpkgs.nixlore.dev>
In-Reply-To: <439056.rc2319898467@nixpkgs.nixlore.dev>
References: <439056@nixpkgs.nixlore.dev> <439056.rc2319898467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439056#discussion_r2319937276
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/aotriton/default.nix b/pkgs/development/rocm-modules/6/aotriton/default.nix
> @@ -2,226 +2,161 @@
> [...]
> +  # tests are intended to be ran manually as test/ python scripts and need accelerator
> +  doCheck = false;
> +  doInstallCheck = false;
> +
> +  cmakeFlags = [
> +    "-Wno-dev"
> +    "-DVENV_DIR=/build/venv"
> +    "-DVENV_BIN_PYTHON=/build/venv/bin/python"

:thinking: these might be extraneous now we have `AOTRITON_INHERIT_SYSTEM_SITE_TRITON`, I'll see if we can drop them entirely
