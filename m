From: "Curious" <Curious@curious.host>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aerion: mark as broken on darwin
Date: Sun, 20 Sep 2026 15:54:37 +0000
Message-ID: <565273.patch.974311da07bd@nixpkgs.nixlore.dev>
In-Reply-To: <565273@nixpkgs.nixlore.dev>
References: <565273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565273/commits/974311da07bdf195b85842ec63a6ba6e6b65a634
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aerion/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ae/aerion/package.nix b/pkgs/by-name/ae/aerion/package.nix
index 02243c94dcf3..96521e752b7b 100644
--- a/pkgs/by-name/ae/aerion/package.nix
+++ b/pkgs/by-name/ae/aerion/package.nix
@@ -99,5 +99,9 @@ buildGoModule {
     license = lib.licenses.asl20;
     mainProgram = "aerion";
     maintainers = with lib.maintainers; [ curious ];
+    # Never built on darwin since first introduction in nixpkgs
+    # Fails to link on Darwin with undefined `_OBJC_CLASS_$_UTType`
+    # (likely requires linking `UniformTypeIdentifiers.framework`)
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
