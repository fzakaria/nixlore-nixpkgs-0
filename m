From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.aio-georss-client: mark broken
Date: Thu, 27 Nov 2025 03:32:27 +0000
Message-ID: <465478.patch.47c9c0c93ea4@nixpkgs.nixlore.dev>
In-Reply-To: <465478@nixpkgs.nixlore.dev>
References: <465478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465478/commits/47c9c0c93ea45943a624dc0cc111bf7fb527635a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b0f76f96c8a73c5e0ac52afccef2ba298aa4f4d3)
---
 pkgs/development/python-modules/aio-georss-client/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/aio-georss-client/default.nix b/pkgs/development/python-modules/aio-georss-client/default.nix
index 2dc971567df3..fe7665a2f9a3 100644
--- a/pkgs/development/python-modules/aio-georss-client/default.nix
+++ b/pkgs/development/python-modules/aio-georss-client/default.nix
@@ -51,6 +51,8 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "aio_georss_client" ];
 
   meta = with lib; {
+    # https://github.com/exxamalte/python-aio-georss-client/issues/63
+    broken = lib.versionAtLeast xmltodict.version "1";
     description = "Python library for accessing GeoRSS feeds";
     homepage = "https://github.com/exxamalte/python-aio-georss-client";
     changelog = "https://github.com/exxamalte/python-aio-georss-client/blob/v${version}/CHANGELOG.md";
