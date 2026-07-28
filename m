From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.xdg-base-dirs: updateScript
Date: Tue, 28 Jul 2026 23:03:32 +0000
Message-ID: <546863.patch.fdf3c541121c@nixpkgs.nixlore.dev>
In-Reply-To: <546863@nixpkgs.nixlore.dev>
References: <546863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546863/commits/fdf3c541121c0ee1ec31650e49f9078e626f19fd
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xdg-base-dirs/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/xdg-base-dirs/default.nix b/pkgs/development/python-modules/xdg-base-dirs/default.nix
index 7d7bc3f14344..28cb9cfa905b 100644
--- a/pkgs/development/python-modules/xdg-base-dirs/default.nix
+++ b/pkgs/development/python-modules/xdg-base-dirs/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   poetry-core,
   pytestCheckHook,
+  nix-update-script,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -29,6 +30,8 @@ buildPythonPackage (finalAttrs: {
     sed -i /addopts/d pyproject.toml
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Implementation of the XDG Base Directory Specification in Python";
     homepage = "https://github.com/srstevenson/xdg-base-dirs";
