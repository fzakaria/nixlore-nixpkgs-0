From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] casacore,casacpp: fix build on darwin
Date: Wed, 20 May 2026 06:57:19 +0000
Message-ID: <522111.c4495470979@nixpkgs.nixlore.dev>
In-Reply-To: <522111@nixpkgs.nixlore.dev>
References: <522111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522111#issuecomment-4495470979
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The link issue has been fixed by applying the following patch:

```
diff --git a/synthesis/CMakeLists.txt b/synthesis/CMakeLists.txt
index e2250f0..59b55dc 100644
--- a/synthesis/CMakeLists.txt
+++ b/synthesis/CMakeLists.txt
@@ -42,6 +42,11 @@ target_link_libraries(casacpp_synthesis PUBLIC PkgConfig::CASACORE)
 # Libsakura dependency
 target_link_libraries(casacpp_synthesis PUBLIC PkgConfig::SAKURA)
 
+# LAPACK / BLAS dependency
+find_package(BLAS REQUIRED)
+find_package(LAPACK REQUIRED)
+target_link_libraries(casacpp_synthesis PRIVATE LAPACK::LAPACK)
+
 # Optional HPG dependency
 if(DEFINED hpg_FOUND AND ${hpg_FOUND})
 	target_link_libraries(casacpp_synthesis PUBLIC hpg::hpg)
```

`casacpp_synthesis` uses LAPACK symbols directly (`dgetrf_`, `dgetri_`, `dposv_`, `dpotri_`), but did not link LAPACK itself. This is exposed on `aarch64-darwin` because Mach-O linking requires these symbols to be resolved when creating the dylib.
