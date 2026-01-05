From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] python3Packages.snappy: add updateScript
Date: Mon, 05 Jan 2026 23:19:18 +0000
Message-ID: <477313.patch.180adfe6969a@nixpkgs.nixlore.dev>
In-Reply-To: <477313@nixpkgs.nixlore.dev>
References: <477313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477313/commits/180adfe6969ab198aa3a97a9a83d0d2af4662f4a
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/snappy/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/snappy/default.nix b/pkgs/development/python-modules/snappy/default.nix
index 7c733a29279b..4a83665023db 100644
--- a/pkgs/development/python-modules/snappy/default.nix
+++ b/pkgs/development/python-modules/snappy/default.nix
@@ -5,6 +5,7 @@
   python,
   buildPythonPackage,
   fetchpatch,
+  nix-update-script,
 
   # build-time dependencies
   setuptools,
@@ -149,6 +150,13 @@ buildPythonPackage rec {
         touch $out
       '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "(.*)_as_released"
+    ];
+  };
+
   meta = {
     description = "Studying the topology and geometry of 3-manifolds, with a focus on hyperbolic structures";
     changelog = "https://snappy.computop.org/news.html";
