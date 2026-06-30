From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] openttd-nml: enable upstream test suite
Date: Tue, 30 Jun 2026 05:46:58 +0000
Message-ID: <536900.patch.d235083af00e@nixpkgs.nixlore.dev>
In-Reply-To: <536900@nixpkgs.nixlore.dev>
References: <536900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536900/commits/d235083af00e9831ec8b41d98d937568c5b4e27f
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openttd-nml/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/op/openttd-nml/package.nix b/pkgs/by-name/op/openttd-nml/package.nix
index b8a62b4f8c02..6d8d61d8f7cc 100644
--- a/pkgs/by-name/op/openttd-nml/package.nix
+++ b/pkgs/by-name/op/openttd-nml/package.nix
@@ -37,6 +37,17 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    export PYTHON=${python3Packages.python}/bin/python
+    export NMLC=$out/bin/nmlc
+
+    make regression
+
+    runHook postInstallCheck
+  '';
+
   meta = {
     changelog = "https://github.com/OpenTTD/nml/releases/tag/${finalAttrs.version}";
     homepage = "https://github.com/OpenTTD/nml";
