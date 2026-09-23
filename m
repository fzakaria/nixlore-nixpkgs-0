From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] python3Packages.gotenberg-client: 0.14.0 -> 1.0.0
Date: Wed, 23 Sep 2026 22:15:17 +0000
Message-ID: <566339.patch.b7dc0c64b31a@nixpkgs.nixlore.dev>
In-Reply-To: <566339@nixpkgs.nixlore.dev>
References: <566339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566339/commits/b7dc0c64b31af113aa4eb75b6be2b10551c0c08a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/stumpylog/gotenberg-client/releases/tag/1.0.0
Diff: https://github.com/stumpylog/gotenberg-client/compare/0.14.0...1.0.0
---
 .../python-modules/gotenberg-client/default.nix    | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gotenberg-client/default.nix b/pkgs/development/python-modules/gotenberg-client/default.nix
index 36cc2a81e674..08acec742836 100644
--- a/pkgs/development/python-modules/gotenberg-client/default.nix
+++ b/pkgs/development/python-modules/gotenberg-client/default.nix
@@ -4,17 +4,20 @@
   fetchFromGitHub,
   hatchling,
   httpx,
+  niquests,
+  python-magic,
+  requests,
 }:
 buildPythonPackage rec {
   pname = "gotenberg-client";
-  version = "0.14.0";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "stumpylog";
     repo = "gotenberg-client";
     tag = version;
-    hash = "sha256-BS/QGapok9iaFNfI3G55F0H4CKHPHS85Qs4G6nt043s=";
+    hash = "sha256-NgfqUgtD70XvpFee8e32rTPe3TOS+JdmCnefzFY4gNY=";
   };
 
   build-system = [ hatchling ];
@@ -24,6 +27,13 @@ buildPythonPackage rec {
   ]
   ++ httpx.optional-dependencies.http2;
 
+  optional-dependencies = {
+    httpx = [ httpx ] ++ httpx.optional-dependencies.http2;
+    magic = [ python-magic ];
+    niquests = [ niquests ];
+    requests = [ requests ];
+  };
+
   # requires running gotenberg service
   doCheck = false;
 
