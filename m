From: "Philipp Bartsch" <phil@grmr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] oniux: make use of compund licenses
Date: Fri, 12 Jun 2026 21:50:14 +0000
Message-ID: <531167.patch.51c432fc5e99@nixpkgs.nixlore.dev>
In-Reply-To: <531167@nixpkgs.nixlore.dev>
References: <531167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531167/commits/51c432fc5e99434790a40860d2281fcccf92e4e4
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/oniux/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/on/oniux/package.nix b/pkgs/by-name/on/oniux/package.nix
index 7b024b54b4ea..b7540163375b 100644
--- a/pkgs/by-name/on/oniux/package.nix
+++ b/pkgs/by-name/on/oniux/package.nix
@@ -30,10 +30,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Isolate Applications over Tor using Linux Namespaces";
     maintainers = with lib.maintainers; [ tnias ];
     platforms = lib.platforms.linux;
-    license = with lib.licenses; [
-      asl20
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     mainProgram = "oniux";
   };
 })
