From: "lillecarl" <git@lillecarl.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages: inherit license in meta packages
Date: Fri, 04 Dec 2026 16:32:27 +0000
Message-ID: <597556.patch.19fda85b6d85@nixpkgs.nixlore.dev>
In-Reply-To: <597556@nixpkgs.nixlore.dev>
References: <597556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597556/commits/19fda85b6d853849419645f7af311a1ed54e5077
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eight mkPythonMetaPackage shims copy description and homepage from the
package they stand for, but not license, so each had none: faiss-cpu,
opencv-contrib-python, opencv-python, opencv-python-headless, passlib,
phonenumberslite, psycopg2-binary and suds-community. They now inherit
it too. Only meta changes; no rebuilds.
---
 pkgs/development/python-modules/faiss-cpu/default.nix      | 2 +-
 .../python-modules/opencv-contrib-python/default.nix       | 2 +-
 .../python-modules/opencv-python-headless/default.nix      | 2 +-
 pkgs/development/python-modules/opencv-python/default.nix  | 2 +-
 pkgs/development/python-modules/passlib/default.nix        | 7 ++++++-
 .../python-modules/phonenumberslite/default.nix            | 7 ++++++-
 .../development/python-modules/psycopg2-binary/default.nix | 2 +-
 pkgs/development/python-modules/suds-community/default.nix | 7 ++++++-
 8 files changed, 23 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/faiss-cpu/default.nix b/pkgs/development/python-modules/faiss-cpu/default.nix
index d74e20249a4d..57ba82e3cbda 100644
--- a/pkgs/development/python-modules/faiss-cpu/default.nix
+++ b/pkgs/development/python-modules/faiss-cpu/default.nix
@@ -8,6 +8,6 @@ mkPythonMetaPackage {
   inherit (faiss) version;
   dependencies = [ faiss ];
   meta = {
-    inherit (faiss.meta) description homepage;
+    inherit (faiss.meta) description homepage license;
   };
 }
diff --git a/pkgs/development/python-modules/opencv-contrib-python/default.nix b/pkgs/development/python-modules/opencv-contrib-python/default.nix
index 0872341e275a..26cdb8bc5fbc 100644
--- a/pkgs/development/python-modules/opencv-contrib-python/default.nix
+++ b/pkgs/development/python-modules/opencv-contrib-python/default.nix
@@ -9,6 +9,6 @@ mkPythonMetaPackage {
   dependencies = [ opencv4 ];
   optional-dependencies = opencv4.optional-dependencies or { };
   meta = {
-    inherit (opencv4.meta) description homepage;
+    inherit (opencv4.meta) description homepage license;
   };
 }
diff --git a/pkgs/development/python-modules/opencv-python-headless/default.nix b/pkgs/development/python-modules/opencv-python-headless/default.nix
index d8dcd2130af3..bad5beb9f982 100644
--- a/pkgs/development/python-modules/opencv-python-headless/default.nix
+++ b/pkgs/development/python-modules/opencv-python-headless/default.nix
@@ -11,6 +11,6 @@ mkPythonMetaPackage {
   # No src of its own, the version comes from opencv4
   passthru.updateScript = null;
   meta = {
-    inherit (opencv4.meta) description homepage;
+    inherit (opencv4.meta) description homepage license;
   };
 }
diff --git a/pkgs/development/python-modules/opencv-python/default.nix b/pkgs/development/python-modules/opencv-python/default.nix
index ee875421a96c..2ea92850ca89 100644
--- a/pkgs/development/python-modules/opencv-python/default.nix
+++ b/pkgs/development/python-modules/opencv-python/default.nix
@@ -9,6 +9,6 @@ mkPythonMetaPackage {
   dependencies = [ opencv4 ];
   optional-dependencies = opencv4.optional-dependencies or { };
   meta = {
-    inherit (opencv4.meta) description homepage;
+    inherit (opencv4.meta) description homepage license;
   };
 }
diff --git a/pkgs/development/python-modules/passlib/default.nix b/pkgs/development/python-modules/passlib/default.nix
index a835196935f8..470503a88a8a 100644
--- a/pkgs/development/python-modules/passlib/default.nix
+++ b/pkgs/development/python-modules/passlib/default.nix
@@ -9,6 +9,11 @@ mkPythonMetaPackage {
   dependencies = [ libpass ];
   optional-dependencies = libpass.optional-dependencies or { };
   meta = {
-    inherit (libpass.meta) changelog description homepage;
+    inherit (libpass.meta)
+      changelog
+      description
+      homepage
+      license
+      ;
   };
 }
diff --git a/pkgs/development/python-modules/phonenumberslite/default.nix b/pkgs/development/python-modules/phonenumberslite/default.nix
index c2e80c478607..293d44f9f1d5 100644
--- a/pkgs/development/python-modules/phonenumberslite/default.nix
+++ b/pkgs/development/python-modules/phonenumberslite/default.nix
@@ -9,6 +9,11 @@ mkPythonMetaPackage {
   dependencies = [ phonenumbers ];
   optional-dependencies = phonenumbers.optional-dependencies or { };
   meta = {
-    inherit (phonenumbers.meta) changelog description homepage;
+    inherit (phonenumbers.meta)
+      changelog
+      description
+      homepage
+      license
+      ;
   };
 }
diff --git a/pkgs/development/python-modules/psycopg2-binary/default.nix b/pkgs/development/python-modules/psycopg2-binary/default.nix
index f0691a2c601b..1169882ebc6c 100644
--- a/pkgs/development/python-modules/psycopg2-binary/default.nix
+++ b/pkgs/development/python-modules/psycopg2-binary/default.nix
@@ -8,6 +8,6 @@ mkPythonMetaPackage {
   dependencies = [ psycopg2 ];
   optional-dependencies = psycopg2.optional-dependencies or { };
   meta = {
-    inherit (psycopg2.meta) description homepage;
+    inherit (psycopg2.meta) description homepage license;
   };
 }
diff --git a/pkgs/development/python-modules/suds-community/default.nix b/pkgs/development/python-modules/suds-community/default.nix
index e3a9d8a12987..4fcf86a5c38f 100644
--- a/pkgs/development/python-modules/suds-community/default.nix
+++ b/pkgs/development/python-modules/suds-community/default.nix
@@ -9,6 +9,11 @@ mkPythonMetaPackage {
   dependencies = [ suds ];
   optional-dependencies = suds.optional-dependencies or { };
   meta = {
-    inherit (suds.meta) changelog description homepage;
+    inherit (suds.meta)
+      changelog
+      description
+      homepage
+      license
+      ;
   };
 }
