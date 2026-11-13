From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-media-driver: allow disabling unfree code, fix license
Date: Fri, 13 Nov 2026 14:20:53 +0000
Message-ID: <587674.rc4564413044@nixpkgs.nixlore.dev>
In-Reply-To: <587674.patch.a86518ea1f44@nixpkgs.nixlore.dev>
References: <587674@nixpkgs.nixlore.dev> <587674.patch.a86518ea1f44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587674#discussion_r4564413044
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-media-driver/package.nix b/pkgs/by-name/in/intel-media-driver/package.nix
> @@ -45,6 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
>    cmakeFlags = [
>      "-DINSTALL_DRIVER_SYSCONF=OFF"
>      "-DLIBVA_DRIVERS_PATH=${placeholder "out"}/lib/dri"
> +    "-DENABLE_NONFREE_KERNELS=${if enableUnfree then "ON" else "OFF"}"

```suggestion
    (cmakeBool "DENABLE_NONFREE_KERNELS" enableUnfree)
```
