From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 0.8.0 -> 0.9.0
Date: Wed, 04 Nov 2026 23:29:02 +0000
Message-ID: <583290.rc4474660611@nixpkgs.nixlore.dev>
In-Reply-To: <583290.patch.93447c33faf5@nixpkgs.nixlore.dev>
References: <583290@nixpkgs.nixlore.dev> <583290.patch.93447c33faf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583290#discussion_r4474660611
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -240,7 +240,16 @@ effectiveStdenv.mkDerivation (finalAttrs: {
> [...]
> +        jinja2
> +        numpy
> +        pyyaml
> +        safetensors
> +        torch
> +        transformers
> +      ]
> +    ))

These inputs are only for `test-conversion-fp8`, which tests the `convert_hf_to_gguf` scripts. This package does not install those scripts, but the test still puts torch and transformers into the build, so IMO it is better to keep only jinja2 and disable the test. With this on top of 112a861, `llama-cpp` (CPU only) builds on x86_64-linux and all 53 remaining tests pass.

```diff
@@ -240,16 +240,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {

   nativeCheckInputs = [
     ctestCheckHook
-    (python3.withPackages (
-      ps: with ps; [
-        jinja2
-        numpy
-        pyyaml
-        safetensors
-        torch
-        transformers
-      ]
-    ))
+    (python3.withPackages (ps: [ ps.jinja2 ]))
   ];

   preCheck =
@@ -268,6 +259,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     "test-arg-parser"
     "test-thread-safety"
     "test-llama-context-model"
+    # Tests convert_hf_to_gguf, which is not installed, and needs torch.
+    "test-conversion-fp8"
   ]
   # icpx DAZ/FTZ makes nlohmann treat 5e-324 as 0 and pass 0.0 to Python.
   ++ optionals syclSupport [
```
