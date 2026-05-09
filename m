From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qrupdate: skip single-precision QR-update tests on aarch64-linux
Date: Sat, 09 May 2026 18:27:25 +0000
Message-ID: <518293.rc3213673745@nixpkgs.nixlore.dev>
In-Reply-To: <518293.patch.e6cb86cbe047@nixpkgs.nixlore.dev>
References: <518293@nixpkgs.nixlore.dev> <518293.patch.e6cb86cbe047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518293#discussion_r3213673745
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qr/qrupdate/package.nix b/pkgs/by-name/qr/qrupdate/package.nix
> @@ -42,10 +42,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  patches =
> +    # https://github.com/mpimd-csc/qrupdate-ng/issues/4
> +    lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
> +      ./disable-zch1dn-test.patch
> +    ]
> +    ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
> +      # single-precision QR-update tests fail orthogonality on aarch64
> +      ./disable-aarch64-single-precision-tests.patch

Slightly more consistent with the previous content to put the comment above the conditional:

```suggestion
    # https://github.com/mpimd-csc/qrupdate-ng/issues/7
    ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
      ./disable-aarch64-single-precision-tests.patch
```
