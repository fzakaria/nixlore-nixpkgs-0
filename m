From: "Sean Buckley" <sean.bck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ciscoPacketTracer{7,8}: force xorg display mode
Date: Thu, 16 Oct 2025 22:49:01 +0000
Message-ID: <452755.patch.c7a5610c1c64@nixpkgs.nixlore.dev>
In-Reply-To: <452755@nixpkgs.nixlore.dev>
References: <452755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452755/commits/c7a5610c1c643141b21d522749ee5e13b91e77d7
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packet Tracer does not natively support wayland.
This patch will allow Packet Tracer to keep working,
even if a user has set `QT_QPA_PLATFORM=wayland`.
---
 pkgs/by-name/ci/ciscoPacketTracer7/package.nix | 1 +
 pkgs/by-name/ci/ciscoPacketTracer8/package.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/by-name/ci/ciscoPacketTracer7/package.nix b/pkgs/by-name/ci/ciscoPacketTracer7/package.nix
index 2dc1b9a5d31c..fb62731ce965 100644
--- a/pkgs/by-name/ci/ciscoPacketTracer7/package.nix
+++ b/pkgs/by-name/ci/ciscoPacketTracer7/package.nix
@@ -85,6 +85,7 @@ let
       runHook preInstall
 
       makeWrapper "$out/opt/pt/bin/PacketTracer7" "$out/bin/packettracer7" \
+        --set QT_QPA_PLATFORM xcb \
         --prefix LD_LIBRARY_PATH : "$out/opt/pt/bin"
 
       runHook postInstall
diff --git a/pkgs/by-name/ci/ciscoPacketTracer8/package.nix b/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
index 3a86c98ae9cf..848b807e6321 100644
--- a/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
+++ b/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
@@ -111,6 +111,7 @@ let
       runHook preInstall
 
       makeWrapper "$out/opt/pt/bin/PacketTracer" "$out/bin/packettracer8" \
+        --set QT_QPA_PLATFORM xcb \
         --prefix LD_LIBRARY_PATH : "$out/opt/pt/bin"
 
       runHook postInstall
