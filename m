From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plugincode: fix with pluggy 1.7
Date: Tue, 10 Nov 2026 21:09:03 +0000
Message-ID: <586403.patch.9a0906a97024@nixpkgs.nixlore.dev>
In-Reply-To: <586403@nixpkgs.nixlore.dev>
References: <586403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586403/commits/9a0906a97024a2660aef1e1cef3b52ecb9eea29d
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/development/python-modules/plugincode/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/plugincode/default.nix b/pkgs/development/python-modules/plugincode/default.nix
index 81623e02e4e6..96865e73f24a 100644
--- a/pkgs/development/python-modules/plugincode/default.nix
+++ b/pkgs/development/python-modules/plugincode/default.nix
@@ -22,6 +22,14 @@ buildPythonPackage rec {
 
   dontConfigure = true;
 
+  # pluggy 1.7 rejects the class-based hookspecs, which nothing ever calls: https://github.com/aboutcode-org/plugincode/issues/14
+  postPatch = ''
+    substituteInPlace src/plugincode/__init__.py \
+      --replace-fail "self.manager.add_hookspecs(sys.modules[module_qname])" ""
+    substituteInPlace src/plugincode/location_provider.py \
+      --replace-fail "self.manager.add_hookspecs(sys.modules[project_name])" ""
+  '';
+
   nativeBuildInputs = [ setuptools-scm ];
 
   propagatedBuildInputs = [
