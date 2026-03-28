From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gvisor: 20251110.0 -> 20260406.0
Date: Sat, 28 Mar 2026 08:47:16 +0000
Message-ID: <503624.rc3004519896@nixpkgs.nixlore.dev>
In-Reply-To: <503624.patch.194ff685cd1d@nixpkgs.nixlore.dev>
References: <503624@nixpkgs.nixlore.dev> <503624.patch.194ff685cd1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503624#discussion_r3004519896
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gv/gvisor/package.nix b/pkgs/by-name/gv/gvisor/package.nix
> @@ -31,7 +31,7 @@ buildGoModule {
>        --replace-fail '"/sbin/ldconfig"' '"${glibc}/bin/ldconfig"'
>    '';
>  
> -  vendorHash = "sha256-Ey4M3NK/+AVkr7r0aA+kAfNk1yVfnDn3Izy7u74HFkE=";
> +  vendorHash = "sha256-WAsNzQBhR133f/nY5nHS7nocmEMJLj4ucSyiTWMOer8=";

The correct hash is `sha256-8Zkgt5hegYEHnG1lF+wLgdru6t3l+Z/qKRvJHukZbPo=` as reproduced in [ofborg](https://logs.ofborg.org/?key=nixos/nixpkgs.503624&attempt_id=461955db-d43f-4473-89bc-5f5375ac1f61).

It's confusing because we are patching go.sum:

1. Build goModules without the patch, you get `sha256-WAsNzQBhR133f/nY5nHS7nocmEMJLj4ucSyiTWMOer8=`.
2. You set the hash.
3. Apply the patch, rebuild
4. Because goModules is a FOD, does not get rebuilt even though its inputs have changed.
5. Build works fine, the important part is that go.sum is correct during build, not the goModules.

But on ofborg,

1. Build goModules with the patch, ofborg gets `sha256-8Zkgt5hegYEHnG1lF+wLgdru6t3l+Z/qKRvJHukZbPo=`
2. Build fails.

I think it is better to just vendor the entire go.sum and set `goSum = ./go.sum;`, `buildGoModule` correctly detects & surfaces a hash mismatch in this case because the go.sum hash is included in the goModule drv name.
