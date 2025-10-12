From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] intel-oneapi.{base,hpc}: init at 2025.2.1.44
Date: Sun, 12 Oct 2025 02:44:18 +0000
Message-ID: <448561.rc2423296567@nixpkgs.nixlore.dev>
In-Reply-To: <448561.patch.977fa287f1b7@nixpkgs.nixlore.dev>
References: <448561@nixpkgs.nixlore.dev> <448561.patch.977fa287f1b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448561#discussion_r2423296567
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/intel-oneapi/base.nix b/pkgs/development/libraries/intel-oneapi/base.nix
> @@ -0,0 +1,254 @@
> [...]
> +
> +  autoPatchelfIgnoreMissingDeps = [
> +    # Needs to be dynamically loaded as it depends on the hardware
> +    "libcuda.so.1"
> +    # All too old, not in nixpkgs anymore
> +    "libffi.so.6"
> +    "libgdbm.so.4"
> +    "libopencl-clang.so.14"

> [!NOTE]
> This is a non-blocking review comment.

Can it work without these? Do you need to use `patchelf` to change the names of the dependencies to a more recent version?
