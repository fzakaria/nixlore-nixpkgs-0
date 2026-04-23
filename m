From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] translatelocally: fix build with gcc15
Date: Thu, 23 Apr 2026 08:54:10 +0000
Message-ID: <512681.patch.fc78c603199b@nixpkgs.nixlore.dev>
In-Reply-To: <512681@nixpkgs.nixlore.dev>
References: <512681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512681/commits/fc78c603199bdcd1d8a51f95fdc390e97b9cdb7c
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gcc15_compat_vnd_marian_missing_include.patch    | 12 ++++++++++++
 pkgs/by-name/tr/translatelocally/package.nix         |  1 +
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/by-name/tr/translatelocally/gcc15_compat_vnd_marian_missing_include.patch

diff --git a/pkgs/by-name/tr/translatelocally/gcc15_compat_vnd_marian_missing_include.patch b/pkgs/by-name/tr/translatelocally/gcc15_compat_vnd_marian_missing_include.patch
new file mode 100644
index 000000000000..615d0a5e22a0
--- /dev/null
+++ b/pkgs/by-name/tr/translatelocally/gcc15_compat_vnd_marian_missing_include.patch
@@ -0,0 +1,12 @@
+diff --git a/3rd_party/bergamot-translator/3rd_party/marian-dev/src/microsoft/quicksand.h b/3rd_party/bergamot-translator/3rd_party/marian-dev/src/microsoft/quicksand.h
+index 87de194..85e85a1 100755
+--- a/3rd_party/bergamot-translator/3rd_party/marian-dev/src/microsoft/quicksand.h
++++ b/3rd_party/bergamot-translator/3rd_party/marian-dev/src/microsoft/quicksand.h
+@@ -5,6 +5,7 @@
+ #include <unordered_set>
+ #include <vector>
+ #include <set>
++#include <cstdint>
+ 
+ namespace marian {
+ 
diff --git a/pkgs/by-name/tr/translatelocally/package.nix b/pkgs/by-name/tr/translatelocally/package.nix
index 14725b44a0e2..46cc3969873c 100644
--- a/pkgs/by-name/tr/translatelocally/package.nix
+++ b/pkgs/by-name/tr/translatelocally/package.nix
@@ -33,6 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./version_without_git.patch
+    ./gcc15_compat_vnd_marian_missing_include.patch
   ];
 
   postPatch = ''
