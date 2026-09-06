From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tensordict: 0.13.0 -> 0.14.1
Date: Sun, 06 Sep 2026 08:52:12 +0000
Message-ID: <558357.rc3943470678@nixpkgs.nixlore.dev>
In-Reply-To: <558357.patch.a3d48d8d73e0@nixpkgs.nixlore.dev>
References: <558357@nixpkgs.nixlore.dev> <558357.patch.a3d48d8d73e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558357#discussion_r3943470678
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchrl/default.nix b/pkgs/development/python-modules/torchrl/default.nix
> @@ -87,6 +88,12 @@ buildPythonPackage (finalAttrs: {
>      hash = "sha256-GdiGZZlx8olRMzl4CJD11S1+q0+pOeCD2wrDPcji5p0=";
>    };
>  
> +  patches = [
> +    # Adapt to tensordict 0.14, where `to_module` preserves parameter/buffer
> +    # registrations unless `preserve_module_state=False` is passed
> +    ./tensordict-0.14-compat.patch

https://github.com/pytorch/rl/commit/6e18e35b2c68be1a56afebfb0676d217925114cd.patch
