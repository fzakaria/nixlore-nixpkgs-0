From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyroaring: Add `updateScript` for automatic updates
Date: Fri, 09 Oct 2026 21:45:11 +0000
Message-ID: <572259.patch.a148699be50b@nixpkgs.nixlore.dev>
In-Reply-To: <572259@nixpkgs.nixlore.dev>
References: <572259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572259/commits/a148699be50b421a7ae677599ada01b39d330cb9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7641ec07891fc70d79e60457f613154f4104c8fe)
---
 pkgs/development/python-modules/pyroaring/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pyroaring/default.nix b/pkgs/development/python-modules/pyroaring/default.nix
index 95c55c276806..6d438a7f22b0 100644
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
