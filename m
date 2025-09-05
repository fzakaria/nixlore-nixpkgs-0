From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] udisks2: 2.10.1 -> 2.10.2
Date: Fri, 05 Sep 2025 10:02:04 +0000
Message-ID: <440380.patch.c704772a52b9@nixpkgs.nixlore.dev>
In-Reply-To: <440380@nixpkgs.nixlore.dev>
References: <440380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440380/commits/c704772a52b9ca01d05af4ecb19a69aea567e46c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/storaged-project/udisks/blob/udisks-2.10.2/NEWS
https://github.com/storaged-project/udisks/security/advisories/GHSA-742q-gggc-473g
https://www.openwall.com/lists/oss-security/2025/08/28/1

Fixes: CVE-2025-8067
(cherry picked from commit d481e1f4aa69d1f47a2a9e5e42069b26f64fc7c1)
---
 pkgs/os-specific/linux/udisks/2-default.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/os-specific/linux/udisks/2-default.nix b/pkgs/os-specific/linux/udisks/2-default.nix
index ff902e215830..d51adac1aad8 100644
--- a/pkgs/os-specific/linux/udisks/2-default.nix
+++ b/pkgs/os-specific/linux/udisks/2-default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   replaceVars,
   pkg-config,
   gnused,
@@ -40,13 +39,13 @@
 
 stdenv.mkDerivation rec {
   pname = "udisks";
-  version = "2.10.1";
+  version = "2.10.2";
 
   src = fetchFromGitHub {
     owner = "storaged-project";
     repo = "udisks";
     rev = "${pname}-${version}";
-    sha256 = "sha256-L8jr1+SJWsCizkPXC8VKDy2eVa7/FpqdB8SkBYq6vwc=";
+    sha256 = "sha256-W0vZY6tYxAJbqxNF3F6F6J6h6XxLT+Fon+LqR6jwFUQ=";
   };
 
   outputs = [
@@ -80,13 +79,6 @@ stdenv.mkDerivation rec {
         util-linux
       ];
     })
-
-    # CVE-2025-6019: https://www.openwall.com/lists/oss-security/2025/06/17/5
-    (fetchpatch {
-      name = "CVE-2025-6019-2.patch";
-      url = "https://www.openwall.com/lists/oss-security/2025/06/17/5/2";
-      hash = "sha256-pgTA6yxQ1o9OU3qBeV1lh2O6mBkaUcc9md4uwFwz+AM=";
-    })
   ];
 
   strictDeps = true;
