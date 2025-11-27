From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.georss-client: mark broken
Date: Thu, 27 Nov 2025 03:32:28 +0000
Message-ID: <465478.patch.00b325c37e91@nixpkgs.nixlore.dev>
In-Reply-To: <465478@nixpkgs.nixlore.dev>
References: <465478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465478/commits/00b325c37e91c9eedcab2a4511292e829283ac3c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4cedbdbf29310a01803b8809e72ac836ed5dc3c7)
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
