From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] python3Packages.torchvision: pass custom stdenv to buildPythonApplication with an override
Date: Fri, 02 Jan 2026 22:44:59 +0000
Message-ID: <476401.patch.8c40583b0e0b@nixpkgs.nixlore.dev>
In-Reply-To: <476401@nixpkgs.nixlore.dev>
References: <476401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476401/commits/8c40583b0e0b694382f5360da5759199f06727a2
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing `stdenv` directly to `buildPythonPackage` or `buildPythonApplication`
is deprecated with `oldestSupportedRelease = 2511`.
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
