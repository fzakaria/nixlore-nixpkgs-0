From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] html5validator: migrate to pyproject
Date: Tue, 02 Jun 2026 12:00:40 +0000
Message-ID: <527108.patch.ca1824739588@nixpkgs.nixlore.dev>
In-Reply-To: <527108@nixpkgs.nixlore.dev>
References: <527108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527108/commits/ca1824739588f414a6cfb66a90165fabdf19c065
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/html5validator/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ht/html5validator/package.nix b/pkgs/by-name/ht/html5validator/package.nix
index 91385d8b3493..1c296fd7da63 100644
--- a/pkgs/by-name/ht/html5validator/package.nix
+++ b/pkgs/by-name/ht/html5validator/package.nix
@@ -8,7 +8,7 @@
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "html5validator";
   version = "0.4.2";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "svenkreiss";
@@ -17,6 +17,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     hash = "sha256-yvclqE4+2R9q/UJU9W95U1/xVJeNj+5eKvT6VQel9k8=";
   };
 
+  build-system = with python3.pkgs; [
+    setuptools
+  ];
+
   propagatedBuildInputs = [
     openjdk
   ]
