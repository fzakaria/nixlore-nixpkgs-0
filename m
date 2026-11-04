From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gajim: 2.6.0 -> 2.7.0
Date: Wed, 04 Nov 2026 01:40:03 +0000
Message-ID: <582950.patch.3e5a7a097e9f@nixpkgs.nixlore.dev>
In-Reply-To: <582950@nixpkgs.nixlore.dev>
References: <582950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582950/commits/3e5a7a097e9fb9da8b5223cf82c862d735ea1441
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gajim/package.nix | 25 +++++++++++--------------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ga/gajim/package.nix b/pkgs/by-name/ga/gajim/package.nix
index 2fc938c59d7a..29ba04d1806a 100644
--- a/pkgs/by-name/ga/gajim/package.nix
+++ b/pkgs/by-name/ga/gajim/package.nix
@@ -42,13 +42,13 @@ let
 in
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "gajim";
-  version = "2.6.0";
+  version = "2.7.0";
 
   src = fetchFromGitLab {
     owner = "gajim";
     repo = "gajim";
     tag = finalAttrs.version;
-    hash = "sha256-VxsfHZvS3m+j/xcd9BFcNZactAzG8kBdv1jDnkCghV4=";
+    hash = "sha256-85ilpq/PMdrXjNdWUTxrdrfcRPdsh8ir5iNbRVgE0xM=";
   };
 
   pyproject = true;
@@ -97,25 +97,22 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   propagatedBuildInputs =
     with python3.pkgs;
     [
-      nbxmpp
-      dbus-python
-      pillow
       css-parser
-      precis-i18n
+      emoji
+      httpx2
       keyring
-      setuptools
-      packaging
-      gssapi
+      nbxmpp
       omemo-dr
+      pillow
+      precis-i18n
+      pysequoia
       qrcode
       sqlalchemy
-      emoji
-      httpx
-      h2
       truststore
-      pysequoia
+      setuptools
     ]
-    ++ httpx.optional-dependencies.socks
+    ++ httpx2.optional-dependencies.http2
+    ++ httpx2.optional-dependencies.socks
     ++ lib.optional enableRST docutils
     ++ extraPythonPackages python3.pkgs;
 
