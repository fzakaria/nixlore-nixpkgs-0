From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pdfding: patch version manually
Date: Mon, 03 Aug 2026 18:22:02 +0000
Message-ID: <548890.patch.68d7d0ab28be@nixpkgs.nixlore.dev>
In-Reply-To: <548890@nixpkgs.nixlore.dev>
References: <548890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548890/commits/68d7d0ab28be776b26b301c9e54577c3a21336e1
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: pyprojectVersionPatchHook not available in
26.05
Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/pd/pdfding/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pd/pdfding/package.nix b/pkgs/by-name/pd/pdfding/package.nix
index 59fe84d69daf..c31c6ef1d0ec 100644
--- a/pkgs/by-name/pd/pdfding/package.nix
+++ b/pkgs/by-name/pd/pdfding/package.nix
@@ -25,8 +25,10 @@ python.pkgs.buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   # remove supervisor from dependencies, we use systemd
+  # and fix version, TODO move to pyprojectVersionPatchHook when it is available in stable 26.05
   postPatch = ''
     sed -i 's/supervisor.*$//' pyproject.toml
+    sed -i 's/^version = .*$/version = "${finalAttrs.version}"/' pyproject.toml
   '';
 
   dependencies =
@@ -65,7 +67,6 @@ python.pkgs.buildPythonPackage (finalAttrs: {
 
   nativeBuildInputs = [
     makeWrapper
-    python.pkgs.pyprojectVersionPatchHook
   ];
 
   optional-dependencies = {
