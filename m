From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zensical: add updateScript
Date: Wed, 18 Nov 2026 07:34:49 +0000
Message-ID: <589796.patch.dd934323ed9c@nixpkgs.nixlore.dev>
In-Reply-To: <589796@nixpkgs.nixlore.dev>
References: <589796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589796/commits/dd934323ed9c7d2624c83812052cb8fa584a7938
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zensical/default.nix       | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/development/python-modules/zensical/default.nix b/pkgs/development/python-modules/zensical/default.nix
index 67a65bb7a0bd..35a5969b8c51 100644
--- a/pkgs/development/python-modules/zensical/default.nix
+++ b/pkgs/development/python-modules/zensical/default.nix
@@ -3,8 +3,12 @@
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
+  nix-update,
+  nix,
   rustPlatform,
   versionCheckHook,
+  writeShellApplication,
+  yq-go,
 
   # dependencies
   click,
@@ -71,6 +75,21 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
 
+  passthru.updateScript = lib.getExe (writeShellApplication {
+    name = "zensical-update";
+    runtimeInputs = [
+      nix
+      nix-update
+      yq-go
+    ];
+    text = ''
+      nix-update zensical
+      toml=$(nix-instantiate --eval -A zensical.src.outPath --json | yq -r)/pyproject.toml
+      version=$(yq -r '.project.dependencies[] | select(test("^zensical-ui==")) | sub("^zensical-ui=="; "")' "$toml")
+      nix-update zensical.ui --version "$version"
+    '';
+  });
+
   meta = {
     description = "Static site generator for documentation";
     longDescription = ''
