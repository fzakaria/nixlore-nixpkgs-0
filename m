From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] python3Packages.plink: add updateScript
Date: Mon, 05 Jan 2026 23:19:09 +0000
Message-ID: <477313.patch.807436d41820@nixpkgs.nixlore.dev>
In-Reply-To: <477313@nixpkgs.nixlore.dev>
References: <477313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477313/commits/807436d41820f321dd9c3569edd53c2c516b1df0
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plink/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/plink/default.nix b/pkgs/development/python-modules/plink/default.nix
index 63e47bf2828e..668cba46ffec 100644
--- a/pkgs/development/python-modules/plink/default.nix
+++ b/pkgs/development/python-modules/plink/default.nix
@@ -5,6 +5,7 @@
   setuptools,
   sphinx,
   tkinter,
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
@@ -28,6 +29,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "plink" ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "(.*)_as_released"
+    ];
+  };
+
   meta = {
     description = "Full featured Tk-based knot and link editor";
     mainProgram = "plink";
