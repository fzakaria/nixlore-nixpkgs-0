From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vectorscan: 5.4.11 -> 5.4.12
Date: Sun, 27 Jul 2025 21:53:14 +0000
Message-ID: <427488.c3124747426@nixpkgs.nixlore.dev>
In-Reply-To: <427488@nixpkgs.nixlore.dev>
References: <427488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427488#issuecomment-3124747426
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I disabled building of benchmarks, building vectorscan works. (Tested on aarch64-darwin)

```diff
diff --git a/pkgs/by-name/ve/vectorscan/package.nix b/pkgs/by-name/ve/vectorscan/package.nix
index 70e42f2b4e30..5c43c3fcccd9 100644
--- a/pkgs/by-name/ve/vectorscan/package.nix
+++ b/pkgs/by-name/ve/vectorscan/package.nix
@@ -58,6 +58,7 @@ stdenv.mkDerivation rec {
   # For generic builds (e.g. x86_64) this can mean using an implementation not optimized for the
   # potentially available more modern hardware extensions (e.g. x86_64 with AVX512).
   cmakeFlags = [
+    "-DBUILD_BENCHMARKS=OFF"
     (if enableShared then "-DBUILD_SHARED_LIBS=ON" else "BUILD_STATIC_LIBS=ON")
   ]
   ++ (
```

The benchmarks are not build for linux anyway, because linux uses `FAT_RUNTIME` (see [benchmarks/CMakeLists.txt](https://github.com/VectorCamp/vectorscan/blob/vectorscan/5.4.12/benchmarks/CMakeLists.txt#L4)).
I think it is acceptable to just disable building the benchmarks as seen in the diff above.
