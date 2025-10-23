From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmake: add --compile-no-warning-as-error to default cmakeFlags
Date: Thu, 23 Oct 2025 15:06:01 +0000
Message-ID: <454937.patch.482281927892@nixpkgs.nixlore.dev>
In-Reply-To: <454937@nixpkgs.nixlore.dev>
References: <454937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454937/commits/482281927892250006543a5469751f6f5ede3c35
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

--compile-no-warning-as-error suppresses the COMPILE_WARNING_AS_ERROR
target property which adds Werror. This seems to be the best practice
way for projects to have Werror on in development and is the intended
mechanism for disabling it in cases where it does not make sense.

https://cmake.org/cmake/help/latest/prop_tgt/COMPILE_WARNING_AS_ERROR.html
---
 pkgs/by-name/cm/cmake/setup-hook.sh | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
index 5e84594934f4..b4a351d6d655 100755
--- a/pkgs/by-name/cm/cmake/setup-hook.sh
+++ b/pkgs/by-name/cm/cmake/setup-hook.sh
@@ -23,6 +23,10 @@ cmakeConfigurePhase() {
         : ${cmakeDir:=.}
     fi
 
+    # https://cmake.org/cmake/help/latest/prop_tgt/COMPILE_WARNING_AS_ERROR.html
+    # Suppress COMPILE_WARNING_AS_ERROR target property which would pass Werror
+    prependToVar cmakeFlags "--compile-no-warning-as-error"
+
     if [ -z "${dontAddPrefix-}" ]; then
         prependToVar cmakeFlags "-DCMAKE_INSTALL_PREFIX=$prefix"
     fi
