From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libblake3: fix cygwin build
Date: Tue, 09 Dec 2025 05:45:16 +0000
Message-ID: <468273.rc2601179889@nixpkgs.nixlore.dev>
In-Reply-To: <468273.rc2595632062@nixpkgs.nixlore.dev>
References: <468273@nixpkgs.nixlore.dev> <468273.rc2595632062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468273#discussion_r2601179889
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libblake3/package.nix b/pkgs/by-name/li/libblake3/package.nix
> @@ -40,6 +40,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
>  
> +  postPatch = lib.optionalString stdenv.hostPlatform.isCygwin ''
> +    substituteInPlace \
> +      blake3_impl.h \
> +      blake3_dispatch.c \
> +      --replace-fail 'defined(_WIN32)' '(defined(_WIN32) || defined(__CYGWIN__))'
> +  '';

Yeah we should send 

```diff
diff --git a/c/blake3_dispatch.c b/c/blake3_dispatch.c
index eae7a01..14dfbbe 100644
--- a/c/blake3_dispatch.c
+++ b/c/blake3_dispatch.c
@@ -235,7 +235,7 @@ void blake3_xof_many(const uint32_t cv[8],
 #if defined(IS_X86)
   const enum cpu_feature features = get_cpu_features();
   MAYBE_UNUSED(features);
-#if !defined(_WIN32) && !defined(BLAKE3_NO_AVX512)
+#if !defined(_WIN32) && !defined(__CYGWIN__) && !defined(BLAKE3_NO_AVX512)
   if (features & AVX512VL) {
     blake3_xof_many_avx512(cv, block, block_len, counter, flags, out, outblocks);
     return;
diff --git a/c/blake3_impl.h b/c/blake3_impl.h
index facd599..88e71e4 100644
--- a/c/blake3_impl.h
+++ b/c/blake3_impl.h
@@ -309,7 +309,7 @@ void blake3_hash_many_avx512(const uint8_t *const *inputs, size_t num_inputs,
                              uint8_t flags, uint8_t flags_start,
                              uint8_t flags_end, uint8_t *out);

-#if !defined(_WIN32)
+#if !defined(_WIN32) && !defined(__CYGWIN__)
 void blake3_xof_many_avx512(const uint32_t cv[8],
                             const uint8_t block[BLAKE3_BLOCK_LEN],
                             uint8_t block_len, uint64_t counter, uint8_t flags,
```

upstream, can you open a PR, put the patch here, and link it?
