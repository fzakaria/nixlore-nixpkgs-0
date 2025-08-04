From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.symbolic: fix update script
Date: Mon, 04 Aug 2025 15:11:27 +0000
Message-ID: <430962.patch.0b1e1429a03b@nixpkgs.nixlore.dev>
In-Reply-To: <430962@nixpkgs.nixlore.dev>
References: <430962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430962/commits/0b1e1429a03b89226cc31b76f050046b6b2677f5
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/symbolic/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/symbolic/default.nix b/pkgs/development/python-modules/symbolic/default.nix
index d5d7fd24905b..fe4b7cff9408 100644
--- a/pkgs/development/python-modules/symbolic/default.nix
+++ b/pkgs/development/python-modules/symbolic/default.nix
@@ -9,6 +9,7 @@
   milksnake,
   cffi,
   pytestCheckHook,
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
@@ -54,6 +55,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "symbolic" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Python library for dealing with symbol files and more";
     homepage = "https://github.com/getsentry/symbolic";
