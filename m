From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: gate libcpuid/libseccomp to what was linked
Date: Sun, 26 Jul 2026 21:24:28 +0000
Message-ID: <539280.rc3653464084@nixpkgs.nixlore.dev>
In-Reply-To: <539280.rc3624595601@nixpkgs.nixlore.dev>
References: <539280@nixpkgs.nixlore.dev> <539280.rc3624595601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539280#discussion_r3653464084
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
> @@ -226,6 +227,10 @@ lib.makeExtensible (
>            inherit src;
>            hash = "sha256-a5XtutX+NS4wOqxeqbscWZMs99teKick5+cQfbCRGxQ=";
>          };
> +
> +        patches = [
> +          ./gate-pkgconfig-optional-deps-2.95.patch

@RaitoBezarius I've rewritten this PR in the way you described, but unfortunately, your 2.94 patch is wrong; see the `lixPackageSets.lix_2_94.nix-serve-ng` failure on `aarch64-darwin` in [my updated `npb` report below](https://github.com/NixOS/nixpkgs/pull/539280#issuecomment-5085453181). Claude pointed out to me that this is because it's missing the necessary change to `lix/libstore/lix-store.pc.in` that can be found in 17a97c09e0d9467dd191a2cfbc800c2a984b5f1b:

```diff
-Requires.private: @AWS_SDK_IF_FOUND@ capnp-rpc libcrypto libcurl libarchive libseccomp sqlite3
+Requires.private: @AWS_SDK_IF_FOUND@ capnp-rpc libcrypto libcurl libarchive @SECCOMP_IF_FOUND@ sqlite3
```
