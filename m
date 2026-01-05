From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] python3Packages.torchvision: pass custom stdenv to buildPythonApplication with an override
Date: Mon, 05 Jan 2026 20:40:32 +0000
Message-ID: <477273.patch.7e4423cebada@nixpkgs.nixlore.dev>
In-Reply-To: <477273@nixpkgs.nixlore.dev>
References: <477273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477273/commits/7e4423cebada04346187d2c0545dc12292c55244
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing `stdenv` directly to `buildPythonPackage` or `buildPythonApplication`
is deprecated with `oldestSupportedRelease = 2511`.

(cherry picked from commit 8c40583b0e0b694382f5360da5759199f06727a2)
---
 pkgs/development/python-modules/torchvision/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/torchvision/default.nix b/pkgs/development/python-modules/torchvision/default.nix
index c13be8dfb523..ce38cc74401c 100644
--- a/pkgs/development/python-modules/torchvision/default.nix
+++ b/pkgs/development/python-modules/torchvision/default.nix
@@ -30,12 +30,10 @@ let
   pname = "torchvision";
   version = "0.24.1";
 in
-buildPythonPackage {
+buildPythonPackage.override { stdenv = torch.stdenv; } {
   format = "setuptools";
   inherit pname version;
 
-  stdenv = torch.stdenv;
-
   src = fetchFromGitHub {
     owner = "pytorch";
     repo = "vision";
