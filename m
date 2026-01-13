From: "Josh Holland" <josh@inv.alid.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ringing-lib: 0-unstable-2025-07-16 -> 0-unstable-2026-05-12
Date: Tue, 13 Jan 2026 12:00:31 +0000
Message-ID: <479650.patch.d568e27e2b4c@nixpkgs.nixlore.dev>
In-Reply-To: <479650@nixpkgs.nixlore.dev>
References: <479650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479650/commits/d568e27e2b4ca50a0aef64a1ea3e80484218bfa6
X-GitHub-Login: jshholland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ringing-lib/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ri/ringing-lib/package.nix b/pkgs/by-name/ri/ringing-lib/package.nix
index 9293906d1e38..02eb201518d3 100644
--- a/pkgs/by-name/ri/ringing-lib/package.nix
+++ b/pkgs/by-name/ri/ringing-lib/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   fetchFromGitHub,
   lib,
-  autoreconfHook,
   pkg-config,
   readline,
   xercesc,
@@ -11,17 +10,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ringing-lib";
-  version = "0-unstable-2025-07-16";
+  version = "0-unstable-2026-05-12";
 
   src = fetchFromGitHub {
     owner = "ringing-lib";
     repo = "ringing-lib";
-    rev = "838d13edb3231d8c122d3222da1b465e2018757f";
-    hash = "sha256-MO5FerQMyWDV/cV2hrY/L+JyhMojtaqPQkw8efaVu1I=";
+    rev = "6d7533186fb89497ab059b91d0e7bd7911cd3f71";
+    hash = "sha256-yxf9w8USn9SVL4QW6XUWwR1rObvbj6Z69O3he3JiGT4=";
   };
 
   nativeBuildInputs = [
-    autoreconfHook
     pkg-config
   ];
   buildInputs = [
@@ -29,6 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
     xercesc
   ];
 
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
   doCheck = true;
 
   passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
