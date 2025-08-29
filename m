From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.webargs: fix tests with newer pytest-asyncio
Date: Fri, 29 Aug 2025 17:59:51 +0000
Message-ID: <438337.patch.ad7c0cb81f12@nixpkgs.nixlore.dev>
In-Reply-To: <438337@nixpkgs.nixlore.dev>
References: <438337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438337/commits/ad7c0cb81f12936b6b9c46253df5426a248ce01a
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/webargs/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/webargs/default.nix b/pkgs/development/python-modules/webargs/default.nix
index 7bd96ac46a0f..43c7700e541d 100644
--- a/pkgs/development/python-modules/webargs/default.nix
+++ b/pkgs/development/python-modules/webargs/default.nix
@@ -16,6 +16,7 @@
   pyramid,
   falcon,
   aiohttp,
+  fetchpatch,
 }:
 
 buildPythonPackage rec {
@@ -28,6 +29,13 @@ buildPythonPackage rec {
     hash = "sha256-DGF97BntTx/2skfNc4VelJ2HBS1xkAk4tx8Mr9kvGRs=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/marshmallow-code/webargs/commit/a6a5043ee34b0a22885b3625de6d4fdffc3b715b.patch";
+      hash = "sha256-EFe76SAklgmBjfM6K8PkB0vHMCSlZ9EKAW9AbnxKmPA=";
+    })
+  ];
+
   build-system = [ flit-core ];
 
   dependencies = [ marshmallow ];
