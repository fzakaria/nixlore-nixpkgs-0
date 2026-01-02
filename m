From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pulumi-aws: fix version in pyproject.toml
Date: Fri, 02 Jan 2026 23:40:24 +0000
Message-ID: <476422.patch.bc85ae629ad5@nixpkgs.nixlore.dev>
In-Reply-To: <476422@nixpkgs.nixlore.dev>
References: <476422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476422/commits/bc85ae629ad5b63bc95f9b3caafd6faab4a42c7a
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pulumi-aws/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/pulumi-aws/default.nix b/pkgs/development/python-modules/pulumi-aws/default.nix
index b7c14d3e2760..21162733cc5f 100644
--- a/pkgs/development/python-modules/pulumi-aws/default.nix
+++ b/pkgs/development/python-modules/pulumi-aws/default.nix
@@ -26,6 +26,14 @@ buildPythonPackage rec {
 
   sourceRoot = "${src.name}/sdk/python";
 
+  postPatch = ''
+    # We need the version of pulumi-aws in its package metadata to be accurate
+    # as this seems to be used to determine which version of the
+    # pulumi-resource-aws plugin to be dynamically downloaded by the pulumi CLI
+    substituteInPlace pyproject.toml \
+      --replace-fail "7.0.0a0+dev" "${version}"
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
