From: "Eduwardo Horibe" <eduhoribe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orca-slicer: Fix upstream version number
Date: Fri, 05 Dec 2025 17:21:17 +0000
Message-ID: <468175.patch.97ea02966974@nixpkgs.nixlore.dev>
In-Reply-To: <468175@nixpkgs.nixlore.dev>
References: <468175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468175/commits/97ea02966974bda43e26ecaf6a561e2a7eb05e53
X-GitHub-Login: eduhoribe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orca-slicer/package.nix             |  4 ++++
 .../patches/fix-upstream-version-number.patch       | 13 +++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/by-name/or/orca-slicer/patches/fix-upstream-version-number.patch

diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
index 03e490f8e0b4..54e7cebf97eb 100644
--- a/pkgs/by-name/or/orca-slicer/package.nix
+++ b/pkgs/by-name/or/orca-slicer/package.nix
@@ -135,6 +135,10 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/SoftFever/OrcaSlicer/commit/d10a06ae11089cd1f63705e87f558e9392f7a167.patch";
       hash = "sha256-t4own5AwPsLYBsGA15id5IH1ngM0NSuWdFsrxMRXmTk=";
     })
+  ]
+  ++ lib.optionals (finalAttrs.version == "2.3.1") [
+    # Fix upstream version number
+    ./patches/fix-upstream-version-number.patch
   ];
 
   doCheck = true;
diff --git a/pkgs/by-name/or/orca-slicer/patches/fix-upstream-version-number.patch b/pkgs/by-name/or/orca-slicer/patches/fix-upstream-version-number.patch
new file mode 100644
index 000000000000..33e16dd46921
--- /dev/null
+++ b/pkgs/by-name/or/orca-slicer/patches/fix-upstream-version-number.patch
@@ -0,0 +1,13 @@
+diff --git a/version.inc b/version.inc
+index 0ca14c629e..09670015aa 100644
+--- a/version.inc
++++ b/version.inc
+@@ -10,7 +10,7 @@ endif()
+ if(NOT DEFINED BBL_INTERNAL_TESTING)
+ set(BBL_INTERNAL_TESTING "0")
+ endif()
+-set(SoftFever_VERSION "2.3.2-dev")
++set(SoftFever_VERSION "2.3.1")
+ string(REGEX MATCH "^([0-9]+)\\.([0-9]+)\\.([0-9]+)"
+        SoftFever_VERSION_MATCH ${SoftFever_VERSION})
+ set(ORCA_VERSION_MAJOR ${CMAKE_MATCH_1})
