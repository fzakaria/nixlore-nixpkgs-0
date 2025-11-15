From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flash-attn: init at 2.8.2
Date: Sat, 15 Nov 2025 09:54:52 +0000
Message-ID: <429821.rc2529741324@nixpkgs.nixlore.dev>
In-Reply-To: <429821.rc2529709484@nixpkgs.nixlore.dev>
References: <429821@nixpkgs.nixlore.dev> <429821.rc2529709484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429821#discussion_r2529741324
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flash-attn/default.nix b/pkgs/development/python-modules/flash-attn/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  # Requires NVIDIA driver.
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "flash_attn" ];
> +
> +  meta = {
> +    broken = !cudaSupport;

Upstream requires either CUDA or ROCm support. We couldn't get it to work with ROCm. Would it be better to just add an assert for `cudaSupport` rather than a `broken` meta attr?
