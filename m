From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bap: fix version metadata
Date: Fri, 21 Aug 2026 10:00:41 +0000
Message-ID: <555006.patch.8031a334afca@nixpkgs.nixlore.dev>
In-Reply-To: <555006@nixpkgs.nixlore.dev>
References: <555006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555006/commits/8031a334afca4c0fa47381aedcff8fe52ec90342
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bap/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/bap/default.nix b/pkgs/development/python-modules/bap/default.nix
index 4767c63c4216..cecfbf1a1309 100644
--- a/pkgs/development/python-modules/bap/default.nix
+++ b/pkgs/development/python-modules/bap/default.nix
@@ -21,6 +21,10 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-d9HST4AF5Jxycfbv/033GAtcU+Moqxf03VHhY1nNE6o=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py --replace-fail '1.1.0' ${finalAttrs.version}
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
