From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyroaring: Add `updateScript` for automatic updates
Date: Fri, 02 Oct 2026 15:03:35 +0000
Message-ID: <569478.patch.7641ec07891f@nixpkgs.nixlore.dev>
In-Reply-To: <569478@nixpkgs.nixlore.dev>
References: <569478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569478/commits/7641ec07891fc70d79e60457f613154f4104c8fe
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyroaring/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pyroaring/default.nix b/pkgs/development/python-modules/pyroaring/default.nix
index 6712f3fdc24c..12bf433b0459 100644
--- a/pkgs/development/python-modules/pyroaring/default.nix
+++ b/pkgs/development/python-modules/pyroaring/default.nix
@@ -6,6 +6,7 @@
   setuptools,
   hypothesis,
   pytestCheckHook,
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
@@ -27,6 +28,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pyroaring" ];
 
+  passthru.updateScript = nix-update-script { };
+
   nativeCheckInputs = [
     hypothesis
     pytestCheckHook
