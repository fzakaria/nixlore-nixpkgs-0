From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] boundary: fix eval on unsupported systems
Date: Thu, 16 Jul 2026 16:38:39 +0000
Message-ID: <542642.patch.cecffd4a1c31@nixpkgs.nixlore.dev>
In-Reply-To: <542642@nixpkgs.nixlore.dev>
References: <542642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542642/commits/cecffd4a1c31eb33a2612427996ac731356a558d
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boundary/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/boundary/package.nix b/pkgs/by-name/bo/boundary/package.nix
index c0c2ead360fc..95c26313ec54 100644
--- a/pkgs/by-name/bo/boundary/package.nix
+++ b/pkgs/by-name/bo/boundary/package.nix
@@ -71,7 +71,11 @@ stdenv.mkDerivation rec {
       jk
       techknowlogick
     ];
-    platforms = lib.platforms.unix;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
     mainProgram = "boundary";
   };
 }
