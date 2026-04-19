From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3.pkgs.rich-tables: enable tests
Date: Sun, 19 Apr 2026 12:36:12 +0000
Message-ID: <511378.patch.80e069f3e175@nixpkgs.nixlore.dev>
In-Reply-To: <511378@nixpkgs.nixlore.dev>
References: <511378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511378/commits/80e069f3e175f01a46b46ef474f8d4564f932331
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rich-tables/default.nix           | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/rich-tables/default.nix b/pkgs/development/python-modules/rich-tables/default.nix
index ede213a60940..d9bd75de0a9e 100644
--- a/pkgs/development/python-modules/rich-tables/default.nix
+++ b/pkgs/development/python-modules/rich-tables/default.nix
@@ -15,6 +15,11 @@
   sqlparse,
   typing-extensions,
 
+  # tests
+  pytestCheckHook,
+  pytest-cov-stub,
+  freezegun,
+
   # passthru
   rgbxy,
 }:
@@ -44,6 +49,13 @@ buildPythonPackage (finalAttrs: {
     typing-extensions
   ];
 
+  nativeBuildInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+    freezegun
+  ]
+  ++ finalAttrs.finalPackage.passthru.optional-dependencies.hue;
+
   optional-dependencies = {
     hue = [
       rgbxy
