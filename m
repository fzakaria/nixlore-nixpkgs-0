From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] python3Packages.gotenberg-client: 1.0.0 -> 1.1.0
Date: Thu, 05 Nov 2026 08:12:47 +0000
Message-ID: <583510.patch.ba8df60ae127@nixpkgs.nixlore.dev>
In-Reply-To: <583510@nixpkgs.nixlore.dev>
References: <583510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583510/commits/ba8df60ae1276704b6e9ebb3725c0e72ba8bd7b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gotenberg-client/default.nix           | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gotenberg-client/default.nix b/pkgs/development/python-modules/gotenberg-client/default.nix
index 08acec742836..2c7ecea6fa1c 100644
--- a/pkgs/development/python-modules/gotenberg-client/default.nix
+++ b/pkgs/development/python-modules/gotenberg-client/default.nix
@@ -4,20 +4,22 @@
   fetchFromGitHub,
   hatchling,
   httpx,
+  httpx2,
+  magika,
   niquests,
   python-magic,
   requests,
 }:
 buildPythonPackage rec {
   pname = "gotenberg-client";
-  version = "1.0.0";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "stumpylog";
     repo = "gotenberg-client";
     tag = version;
-    hash = "sha256-NgfqUgtD70XvpFee8e32rTPe3TOS+JdmCnefzFY4gNY=";
+    hash = "sha256-gCwcNEAgNMp9cIPonNfJRX5PBNCYpp54Fi0HDR1Wks8=";
   };
 
   build-system = [ hatchling ];
@@ -29,7 +31,9 @@ buildPythonPackage rec {
 
   optional-dependencies = {
     httpx = [ httpx ] ++ httpx.optional-dependencies.http2;
+    httpx2 = [ httpx2 ] ++ httpx2.optional-dependencies.http2;
     magic = [ python-magic ];
+    magika = [ magika ];
     niquests = [ niquests ];
     requests = [ requests ];
   };
