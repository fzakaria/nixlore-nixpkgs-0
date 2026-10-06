From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torch-geometric: 2.8.0.post1 -> 2.8.1
Date: Tue, 06 Oct 2026 07:19:51 +0000
Message-ID: <570792.patch.2b473e88afff@nixpkgs.nixlore.dev>
In-Reply-To: <570792@nixpkgs.nixlore.dev>
References: <570792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570792/commits/2b473e88afff56d772c46c2e79a3a09bec76b780
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyg-team/pytorch_geometric/compare/2.8.0.post1...2.8.1

Changelog: https://github.com/pyg-team/pytorch_geometric/blob/2.8.1/CHANGELOG.md
---
 .../python-modules/torch-geometric/default.nix        | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/torch-geometric/default.nix b/pkgs/development/python-modules/torch-geometric/default.nix
index dc7b4a57f9c2..422ce0871cab 100644
--- a/pkgs/development/python-modules/torch-geometric/default.nix
+++ b/pkgs/development/python-modules/torch-geometric/default.nix
@@ -79,7 +79,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "torch-geometric";
-  version = "2.8.0.post1";
+  version = "2.8.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -87,9 +87,16 @@ buildPythonPackage (finalAttrs: {
     owner = "pyg-team";
     repo = "pytorch_geometric";
     tag = finalAttrs.version;
-    hash = "sha256-O9Nr+gYTz1t+h9gekukoucZDXNHYCDCIOgjF72YACLc=";
+    hash = "sha256-GqKDNmetxBND33+ctd12PpxzCgwaF4Id+Pjr7kjQUSs=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+        'version="2.8.0.post1"' \
+        'version="${finalAttrs.version}"'
+  '';
+
   build-system = [
     flit-core
   ];
