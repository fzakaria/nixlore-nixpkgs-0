From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.timelib: move cython to build-system
Date: Sun, 06 Sep 2026 13:53:16 +0000
Message-ID: <560553.patch.fae079eaf888@nixpkgs.nixlore.dev>
In-Reply-To: <560553@nixpkgs.nixlore.dev>
References: <560553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560553/commits/fae079eaf8883d46a7fb6f0879cb70be22ade3f2
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/timelib/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/timelib/default.nix b/pkgs/development/python-modules/timelib/default.nix
index 9c7bd101aa3a..cd96b0226aba 100644
--- a/pkgs/development/python-modules/timelib/default.nix
+++ b/pkgs/development/python-modules/timelib/default.nix
@@ -18,9 +18,10 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-0bInBlVxhuYFjaiLoPhYN0AbKuneFX9ZNT3JeNglGHo=";
   };
 
-  build-system = [ setuptools ];
-
-  nativeBuildInputs = [ cython ];
+  build-system = [
+    cython
+    setuptools
+  ];
 
   pythonImportsCheck = [ "timelib" ];
 
