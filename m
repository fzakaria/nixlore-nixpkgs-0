From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] webmacs: pass custom stdenv to buildPythonApplication with an override
Date: Mon, 05 Jan 2026 20:40:25 +0000
Message-ID: <477273.patch.564584a6e1ac@nixpkgs.nixlore.dev>
In-Reply-To: <477273@nixpkgs.nixlore.dev>
References: <477273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477273/commits/564584a6e1acecd615988f28da35ec8761608e04
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing `stdenv` directly to `buildPythonPackage` or `buildPythonApplication`
is deprecated with `oldestSupportedRelease = 2511`.

(cherry picked from commit 4abb28013cdcc2811a95934f47fb66edf0ae736a)
---
 pkgs/applications/networking/browsers/webmacs/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/webmacs/default.nix b/pkgs/applications/networking/browsers/webmacs/default.nix
index 737affc42bb9..a3816002a53b 100644
--- a/pkgs/applications/networking/browsers/webmacs/default.nix
+++ b/pkgs/applications/networking/browsers/webmacs/default.nix
@@ -7,9 +7,7 @@
   herbstluftwm,
 }:
 
-mkDerivationWith python3Packages.buildPythonApplication rec {
-  inherit stdenv;
-
+mkDerivationWith (python3Packages.buildPythonApplication.override { inherit stdenv; }) rec {
   pname = "webmacs";
   version = "0.8";
   format = "setuptools";
