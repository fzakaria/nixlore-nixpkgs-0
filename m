From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] tritonclient: fix eval on unsupported systems
Date: Mon, 10 Aug 2026 14:31:06 +0000
Message-ID: <551162.patch.8d06d746e2a2@nixpkgs.nixlore.dev>
In-Reply-To: <551162@nixpkgs.nixlore.dev>
References: <551162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551162/commits/8d06d746e2a226b11f296bdbed50d03d71c81910
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
