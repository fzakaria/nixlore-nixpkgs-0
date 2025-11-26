From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ciscoPacketTracer7: mark as vulnerable
Date: Wed, 26 Nov 2025 23:39:15 +0000
Message-ID: <465424.patch.2c39a89607e7@nixpkgs.nixlore.dev>
In-Reply-To: <465424@nixpkgs.nixlore.dev>
References: <465424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465424/commits/2c39a89607e7f181defb0ed06280d24bb62bceb3
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6cfa812ea117c6dafd2fbf9926c745d8831cdd4f)
---
 pkgs/by-name/ci/ciscoPacketTracer7/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ci/ciscoPacketTracer7/package.nix b/pkgs/by-name/ci/ciscoPacketTracer7/package.nix
index ac03c46f59f4..64cc044d0f15 100644
--- a/pkgs/by-name/ci/ciscoPacketTracer7/package.nix
+++ b/pkgs/by-name/ci/ciscoPacketTracer7/package.nix
@@ -6,6 +6,7 @@
   dpkg,
   lndir,
   makeDesktopItem,
+  libsForQt5,
   makeWrapper,
   requireFile,
 }:
@@ -98,5 +99,12 @@ stdenv.mkDerivation {
       gepbird
     ];
     platforms = [ "x86_64-linux" ];
+    knownVulnerabilities = [
+      ''
+        Cisco Packet Tracer 7 ships with qt5 qtwebengine.
+
+        ${lib.head libsForQt5.qtwebengine.meta.knownVulnerabilities}
+      ''
+    ];
   };
 }
