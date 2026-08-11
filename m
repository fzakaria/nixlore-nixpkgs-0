From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] tritonclient: fix eval on unsupported systems
Date: Tue, 11 Aug 2026 21:00:57 +0000
Message-ID: <551622.patch.dbac8e51caee@nixpkgs.nixlore.dev>
In-Reply-To: <551622@nixpkgs.nixlore.dev>
References: <551622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551622/commits/dbac8e51caee6c2c83648c8fae5f197742c82c52
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8d06d746e2a226b11f296bdbed50d03d71c81910)
---
 pkgs/development/python-modules/tritonclient/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tritonclient/default.nix b/pkgs/development/python-modules/tritonclient/default.nix
index 419de8bda9b7..ec393bb95fef 100644
--- a/pkgs/development/python-modules/tritonclient/default.nix
+++ b/pkgs/development/python-modules/tritonclient/default.nix
@@ -69,6 +69,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/triton-inference-server/client";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ happysalada ];
-    platforms = lib.platforms.linux;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
   };
 }
