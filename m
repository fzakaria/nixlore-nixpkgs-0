From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canokey-qemu: 0-unstable-2023-06-06 -> 0-unstable-2026-03-24, unbreak
Date: Sat, 28 Mar 2026 23:03:55 +0000
Message-ID: <504226.rc3005437027@nixpkgs.nixlore.dev>
In-Reply-To: <504226@nixpkgs.nixlore.dev>
References: <504226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504226#discussion_r3005437027
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
> @@ -90,7 +90,7 @@
>    liburing,
>    fuseSupport ? stdenv.hostPlatform.isLinux && !minimal,
>    fuse3,
> -  canokeySupport ? false,
> +  canokeySupport ? true,

Should be
```suggestion
  canokeySupport ? !minimal,
```
to match the previous default, or possibly even
```suggestion
  canokeySupport ? !minimal && nixosTestRunner,
```
because it feels not great to me to be pulling in a vendored Mbed TLS into the default QEMU configuration, given that upstream have been years behind at updating it in the past.

(If we could point it at our `mbedtls` package I wouldn’t have this concern.)
