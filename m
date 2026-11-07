From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ulid-transform: remove dependency on pytest-benchmark to reduce closure size
Date: Sat, 07 Nov 2026 02:18:43 +0000
Message-ID: <584240.patch.e1821682334a@nixpkgs.nixlore.dev>
In-Reply-To: <584240@nixpkgs.nixlore.dev>
References: <584240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584240/commits/e1821682334a46c036d9628e4dc6e80dee2792b4
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ulid-transform/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/ulid-transform/default.nix b/pkgs/development/python-modules/ulid-transform/default.nix
index 9e39b3357452..c0b1f2816784 100644
--- a/pkgs/development/python-modules/ulid-transform/default.nix
+++ b/pkgs/development/python-modules/ulid-transform/default.nix
@@ -30,14 +30,11 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    pytest-benchmark
     pytest-codspeed
     pytest-cov-stub
     pytestCheckHook
   ];
 
-  pytestFlags = [ "--benchmark-disable" ];
-
   pythonImportsCheck = [ "ulid_transform" ];
 
   meta = {
