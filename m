From: "yjymosheng" <yjymosheng@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rocs: add missing qtscxml dependency
Date: Fri, 04 Dec 2026 08:14:21 +0000
Message-ID: <597403.patch.c3df2008174a@nixpkgs.nixlore.dev>
In-Reply-To: <597403@nixpkgs.nixlore.dev>
References: <597403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597403/commits/c3df2008174a627f3fe163a98ef08fc0e382e175
X-GitHub-Login: yjymosheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: yjymosheng <yjymosheng@gmail.com>
---
 pkgs/kde/gear/rocs/default.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/kde/gear/rocs/default.nix b/pkgs/kde/gear/rocs/default.nix
index 7b0e805ff812..1d91e02caab2 100644
--- a/pkgs/kde/gear/rocs/default.nix
+++ b/pkgs/kde/gear/rocs/default.nix
@@ -1,9 +1,20 @@
 {
   mkKdeDerivation,
+  lib,
   boost,
+  qtscxml,
 }:
 mkKdeDerivation {
   pname = "rocs";
 
-  extraBuildInputs = [ boost ];
+  extraBuildInputs = [
+    boost
+    qtscxml
+  ];
+
+  meta = {
+    maintainers = with lib.maintainers; [
+      yjymosheng
+    ];
+  };
 }
