From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.georss-client: mark broken
Date: Thu, 27 Nov 2025 02:38:26 +0000
Message-ID: <465474.patch.4cedbdbf2931@nixpkgs.nixlore.dev>
In-Reply-To: <465474@nixpkgs.nixlore.dev>
References: <465474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465474/commits/4cedbdbf29310a01803b8809e72ac836ed5dc3c7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/georss-client/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/georss-client/default.nix b/pkgs/development/python-modules/georss-client/default.nix
index 8229681e723a..77660982bcaf 100644
--- a/pkgs/development/python-modules/georss-client/default.nix
+++ b/pkgs/development/python-modules/georss-client/default.nix
@@ -39,6 +39,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "georss_client" ];
 
   meta = with lib; {
+    broken = lib.versionAtLeast xmltodict.version "1";
     description = "Python library for accessing GeoRSS feeds";
     homepage = "https://github.com/exxamalte/python-georss-client";
     changelog = "https://github.com/exxamalte/python-georss-client/releases/tag/${src.tag}";
