From: "phlip9" <phlip9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sgx-psw: 2.25 -> 2.27; sgx-azure-dcap-client: 1.12.3 -> 1.13.0-pre0; nixos/aesmd: unbreak; sgx-sdk: drop
Date: Fri, 20 Feb 2026 05:39:25 +0000
Message-ID: <489368.rc2831479438@nixpkgs.nixlore.dev>
In-Reply-To: <489368.rc2818911954@nixpkgs.nixlore.dev>
References: <489368@nixpkgs.nixlore.dev> <489368.rc2818911954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489368#discussion_r2831479438
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx/psw/default.nix b/pkgs/os-specific/linux/sgx/psw/default.nix
> @@ -72,8 +72,8 @@ stdenv.mkDerivation rec {
>        grep -q 'ae_file_name=${dcap.filename}' "$src/external/dcap_source/QuoteGeneration/download_prebuilt.sh" \
>          || (echo "Could not find expected prebuilt DCAP ${dcap.filename} in linux-sgx source" >&2 && exit 1)
>  
> -      tar -xzvf ${dcap.prebuilt} -C $sourceRoot/external/dcap_source ./prebuilt/
> -      tar -xzvf ${dcap.prebuilt} -C $sourceRoot/external/dcap_source/QuoteGeneration ./psw/
> +      tar -xzvf ${dcap.prebuilt} -C $sourceRoot/external/dcap_source prebuilt/
> +      tar -xzvf ${dcap.prebuilt} -C $sourceRoot/external/dcap_source/QuoteGeneration psw/

For some reason the paths changed slightly between releases and `tar` fails to extract unless the paths match exactly:

```
$ tar -tvf /nix/store/wwrz1bajkv340p7168fald0fhm7jghj9-prebuilt_dcap_1.24.tar.gz
drwxr-xr-x bgotowal/intelall 0 2025-10-29 17:07 prebuilt/
drwxr-xr-x bgotowal/intelall 0 2025-10-29 17:07 prebuilt/opa_bin/
-rw------- bgotowal/intelall 227664 2025-10-29 17:07 prebuilt/opa_bin/policy.wasm
drwxr-xr-x bgotowal/intelall      0 2025-10-29 00:44 prebuilt/openssl/
drwxr-xr-x bgotowal/intelall      0 2025-10-29 18:45 prebuilt/openssl/lib/
-rw-r--r-- bgotowal/intelall 9606146 2025-10-29 21:52 prebuilt/openssl/lib/libcrypto.a
drwxr-xr-x bgotowal/intelall       0 2025-10-29 00:41 prebuilt/openssl/lib/linux64/
-rw-r--r-- bgotowal/intelall 9606146 2025-10-29 21:59 prebuilt/openssl/lib/linux64/libcrypto.a
# ...

$ tar -tvf /nix/store/2mxs3avyf51rr8wd1l2lglwllpx43pjb-prebuilt_dcap_1.23.tar.gz
drwxrwxr-x feng/feng         0 2024-09-09 16:20 ./
drwxrwxr-x feng/feng         0 2024-07-10 16:29 ./prebuilt/
drwxrwxr-x feng/feng         0 2024-07-25 17:25 ./prebuilt/opa_bin/
-rw------- feng/feng    227664 2024-07-25 17:25 ./prebuilt/opa_bin/policy.wasm
drwxrwxr-x feng/feng         0 2024-07-10 16:21 ./prebuilt/openssl/
drwxrwxr-x feng/feng         0 2024-07-10 16:21 ./prebuilt/openssl/inc/
drwxrwxr-x feng/feng         0 2024-07-10 16:21 ./prebuilt/openssl/inc/openssl/
-rw-rw-r-- feng/feng     29352 2024-07-10 16:21 ./prebuilt/openssl/inc/openssl/ocsp.h
# ...
```
