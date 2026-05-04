From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.utitools: mark broken on darwin
Date: Mon, 04 May 2026 20:04:20 +0000
Message-ID: <516614.patch.7137547c0035@nixpkgs.nixlore.dev>
In-Reply-To: <516614@nixpkgs.nixlore.dev>
References: <516614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516614/commits/7137547c00358f86bf6a9ea9e1f846dabaf27206
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/utitools/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/utitools/default.nix b/pkgs/development/python-modules/utitools/default.nix
index f003e336e480..3888c79f1674 100644
--- a/pkgs/development/python-modules/utitools/default.nix
+++ b/pkgs/development/python-modules/utitools/default.nix
@@ -32,6 +32,9 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [ pytestCheckHook ];
 
   meta = {
+    # Requires pyobjc-framework-coreservices and pyobjc-framework-uniformtypeidentifiers
+    # which are currently not packaged in nixpgs.
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Utilities for working with Uniform Type Identifiers";
     homepage = "https://github.com/RhetTbull/utitools";
     changelog = "https://github.com/RhetTbull/utitools/blob/${finalAttrs.src.tag}/CHANGELOG.md";
