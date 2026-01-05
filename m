From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] python3Packages.warp-lang: pass custom stdenv to buildPythonApplication with an override
Date: Mon, 05 Jan 2026 20:40:37 +0000
Message-ID: <477273.patch.3fb1d9de30fb@nixpkgs.nixlore.dev>
In-Reply-To: <477273@nixpkgs.nixlore.dev>
References: <477273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477273/commits/3fb1d9de30fb7af570c517aab6c8d631a5907bc1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing `stdenv` directly to `buildPythonPackage` or `buildPythonApplication`
is deprecated with `oldestSupportedRelease = 2511`.

(cherry picked from commit 5f4c3b6941adc211c06b33d14b4dc97e10eee7ec)
---
 pkgs/development/python-modules/warp-lang/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/warp-lang/default.nix b/pkgs/development/python-modules/warp-lang/default.nix
index 414d62197ace..7e4a0a7e41ee 100644
--- a/pkgs/development/python-modules/warp-lang/default.nix
+++ b/pkgs/development/python-modules/warp-lang/default.nix
@@ -43,7 +43,7 @@ let
 
   libmathdx = callPackage ./libmathdx.nix { };
 in
-buildPythonPackage {
+buildPythonPackage.override { stdenv = effectiveStdenv; } {
   pname = "warp-lang";
   inherit version;
   pyproject = true;
@@ -53,8 +53,6 @@ buildPythonPackage {
   # provided by NVCC.
   __structuredAttrs = true;
 
-  stdenv = effectiveStdenv;
-
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "warp";
