From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Modules.pymupdf: filter out unwanted releases on update
Date: Fri, 24 Jul 2026 18:45:17 +0000
Message-ID: <545339.patch.7e1b8e5f711b@nixpkgs.nixlore.dev>
In-Reply-To: <545339@nixpkgs.nixlore.dev>
References: <545339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545339/commits/7e1b8e5f711b0af687230aba458c5b4efd742700
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymupdf/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/pymupdf/default.nix b/pkgs/development/python-modules/pymupdf/default.nix
index a879125bd8e7..f5f81a8ef752 100644
--- a/pkgs/development/python-modules/pymupdf/default.nix
+++ b/pkgs/development/python-modules/pymupdf/default.nix
@@ -29,6 +29,9 @@
   fonttools,
   pillow,
   pymupdf-fonts,
+
+  # update
+  nix-update-script,
 }:
 
 let
@@ -239,6 +242,11 @@ buildPythonPackage (finalAttrs: {
     export PYMUPDF_SYSINSTALL_TEST=1
   '';
 
+  # Filter out `internal`, platform-specific, etc. releases
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=([\\d]+\\.[\\d]+\\.[\\d]+(\\.[\\d]+)?)" ];
+  };
+
   meta = {
     description = "Python bindings for MuPDF's rendering library";
     homepage = "https://github.com/pymupdf/PyMuPDF";
