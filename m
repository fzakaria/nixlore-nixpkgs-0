From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apt-dater: 1.0.4-unstable-2024-10-04 -> 1.0.4-unstable-2026-02-15 (`gcc-15` fix)
Date: Sun, 15 Feb 2026 09:31:01 +0000
Message-ID: <490610.patch.201b2d812415@nixpkgs.nixlore.dev>
In-Reply-To: <490610@nixpkgs.nixlore.dev>
References: <490610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490610/commits/201b2d812415f85ccaafc351e4118950c45e6099
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build fails on `master` as
https://hydra.nixos.org/build/320776415:

```
sighandler.c: In function 'setSigHandler':
sighandler.c:68:18: error: passing argument 2 of 'signal' from incompatible pointer type [-Wincompatible-pointer-types]
   68 |  signal(SIGTERM, sigtermSigHandler);
      |                  ^~~~~~~~~~~~~~~~~
      |                  |
      |                  void (*)(void)
```
---
 pkgs/by-name/ap/apt-dater/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/apt-dater/package.nix b/pkgs/by-name/ap/apt-dater/package.nix
index 882b67f1097f..ee8b59987685 100644
--- a/pkgs/by-name/ap/apt-dater/package.nix
+++ b/pkgs/by-name/ap/apt-dater/package.nix
@@ -12,17 +12,18 @@
   popt,
   libxslt,
   screen,
+  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation {
   pname = "apt-dater";
-  version = "1.0.4-unstable-2024-10-04";
+  version = "1.0.4-unstable-2026-02-15";
 
   src = fetchFromGitHub {
     owner = "DE-IBH";
     repo = "apt-dater";
-    rev = "113ea9b72d318f316ea7cac8ddad5be004787a22";
-    hash = "sha256-/Ufa/pEbqD25kp+k0zm9MuLS1zG+xWqhpBkL7ng2+Bo=";
+    rev = "eb3df6923262051082df2e9377516553da9ba508";
+    hash = "sha256-I5TQ6sPIWD7jllelkvYjLa/7FI2IpWsGRS4FsxXQKGs=";
   };
 
   nativeBuildInputs = [
@@ -66,6 +67,12 @@ stdenv.mkDerivation {
 
   doCheck = true;
 
+  # Use unstable to pull in gcc-15 fixes:
+  #   https://github.com/DE-IBH/apt-dater/pull/187
+  passthru.updateScript = unstableGitUpdater {
+    tagPrefix = "v";
+  };
+
   meta = {
     homepage = "https://github.com/DE-IBH/apt-dater";
     description = "Terminal-based remote package update manager";
