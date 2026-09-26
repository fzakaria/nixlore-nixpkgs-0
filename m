From: "yodaldevoid" <yodaldevoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ccextractor
Date: Sat, 26 Sep 2026 01:28:29 +0000
Message-ID: <557024.c5841953821@nixpkgs.nixlore.dev>
In-Reply-To: <557024@nixpkgs.nixlore.dev>
References: <557024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557024#issuecomment-5841953821
X-GitHub-Login: yodaldevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get `ccextractor` building with the following patch.

```patch
diff --git a/src/lib_ccx/CMakeLists.txt b/src/lib_ccx/CMakeLists.txt
index 4f329bca..a57a1ba9 100644
--- a/src/lib_ccx/CMakeLists.txt
+++ b/src/lib_ccx/CMakeLists.txt
@@ -16,6 +16,8 @@ pkg_check_modules (GPAC REQUIRED gpac)
 set (EXTRA_INCLUDES ${EXTRA_INCLUDES} ${GPAC_INCLUDE_DIRS})
 set (EXTRA_LIBS ${EXTRA_LIBS} ${GPAC_LIBRARIES})
 
+add_compile_definitions(GPAC_ALLOW_UNSAFE_STRFUNC)
+
 if (WITH_FFMPEG)
     find_package(PkgConfig)
 

```
