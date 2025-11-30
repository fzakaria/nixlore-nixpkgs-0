From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ebtks: unstable-2017-09-23 -> 1.6.40-unstable-2025-05-06
Date: Sun, 30 Nov 2025 10:52:11 +0000
Message-ID: <466531.patch.9eb632b96f7f@nixpkgs.nixlore.dev>
In-Reply-To: <466531@nixpkgs.nixlore.dev>
References: <466531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466531/commits/9eb632b96f7f769d7a18acb705e978590c8f8bf8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6f79134a20d9339390243c538622edc1602dc6a7)
---
 pkgs/by-name/eb/ebtks/package.nix | 24 +++++++-----------------
 1 file changed, 7 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/eb/ebtks/package.nix b/pkgs/by-name/eb/ebtks/package.nix
index 49ebea565d7a..bdf8eed76cd7 100644
--- a/pkgs/by-name/eb/ebtks/package.nix
+++ b/pkgs/by-name/eb/ebtks/package.nix
@@ -8,35 +8,25 @@
 
 stdenv.mkDerivation {
   pname = "ebtks";
-  version = "unstable-2017-09-23";
+  version = "1.6.40-unstable-2025-05-06";
 
   src = fetchFromGitHub {
     owner = "BIC-MNI";
     repo = "EBTKS";
-    rev = "67e4e197d8a32d6462c9bdc7af44d64ebde4fb5c";
-    hash = "sha256-+MIRE2NdRH7IQrstK3WRqft6l9I+UGD6j0G7Q6LhOKg=";
+    rev = "7317b54d79bd7d80b5361dc44a7966709d9a8b36";
+    hash = "sha256-kp3uPvsIker8918stsVUdMC72A6Jz0K7r5PFDLbWqNo=";
   };
 
-  # error: use of undeclared identifier 'finite'; did you mean 'isfinite'?
-  postPatch = ''
-    substituteInPlace templates/EBTKS/SimpleArray.h \
-      --replace "#define FINITE(x) finite(x)" "#define FINITE(x) isfinite(x)"
-  ''
-  # error: ISO C++17 does not allow 'register' storage class specifier
-  + ''
-    find . -type f -exec sed -i -e 's/register //g' {} +
-  '';
-
   nativeBuildInputs = [ cmake ];
   buildInputs = [ libminc ];
 
   cmakeFlags = [ "-DLIBMINC_DIR=${libminc}/lib/cmake" ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/BIC-MNI/EBTKS";
     description = "Library for working with MINC files";
-    maintainers = with maintainers; [ bcdarwin ];
-    platforms = platforms.unix;
-    license = licenses.free;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+    platforms = lib.platforms.unix;
+    license = lib.licenses.free;
   };
 }
