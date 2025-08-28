From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apparmor-utils: use libapparmor from python3Packages to fix overriding python version
Date: Thu, 28 Aug 2025 14:04:40 +0000
Message-ID: <437919.patch.6fceaa2ad5fb@nixpkgs.nixlore.dev>
In-Reply-To: <437919@nixpkgs.nixlore.dev>
References: <437919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437919/commits/6fceaa2ad5fb40a7b0dbed1fba92dce1988f3f55
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apparmor-utils/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/apparmor-utils/package.nix b/pkgs/by-name/ap/apparmor-utils/package.nix
index 62cb71d218f5..68959cdab171 100644
--- a/pkgs/by-name/ap/apparmor-utils/package.nix
+++ b/pkgs/by-name/ap/apparmor-utils/package.nix
@@ -12,10 +12,12 @@
   buildPackages,
 
   # apparmor deps
-  libapparmor,
   apparmor-parser,
   apparmor-teardown,
 }:
+let
+  inherit (python3Packages) libapparmor;
+in
 python3Packages.buildPythonApplication {
   pname = "apparmor-utils";
   inherit (libapparmor) version src;
