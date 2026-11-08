From: =?utf-8?q?Art=C5=ABras_=C5=A0lajus?= <x11@arturaz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonlight-qt: disable the QML disk cache
Date: Sun, 08 Nov 2026 21:05:01 +0000
Message-ID: <585113.patch.95c0c2114e64@nixpkgs.nixlore.dev>
In-Reply-To: <585113@nixpkgs.nixlore.dev>
References: <585113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585113/commits/95c0c2114e64b22b40e8befc6920cdb484bc1a32
X-GitHub-Login: arturaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moonlight's QML is compiled into the binary as Qt resources (qrc:/), which
qtdeclarative's dont-cache-nix-store-paths.patch doesn't cover. Their disk
cache entries look current across versions, so after updating from 6.1.0,
6.2.0 ran 6.1.0's QML and hung at "Starting Desktop...". Upstream's Flatpak
disables the cache the same way.

Fixes #585085

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 pkgs/by-name/mo/moonlight-qt/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/mo/moonlight-qt/package.nix b/pkgs/by-name/mo/moonlight-qt/package.nix
index 67f4cc684d7d..37e0b1ea5e86 100644
--- a/pkgs/by-name/mo/moonlight-qt/package.nix
+++ b/pkgs/by-name/mo/moonlight-qt/package.nix
@@ -94,6 +94,18 @@ stdenv.mkDerivation (finalAttrs: {
 
   qmakeFlags = [ "CONFIG+=disable-prebuilts" ];
 
+  # Moonlight's QML is compiled into the binary as Qt resources (qrc:/), which
+  # qtdeclarative's dont-cache-nix-store-paths.patch doesn't cover. Their disk cache
+  # entries look current across versions, so after an update the previous version's
+  # QML runs (6.2.0 then hangs at "Starting Desktop..."). Upstream's Flatpak disables
+  # the cache too: https://github.com/moonlight-stream/moonlight-qt/issues/2029
+  # https://github.com/NixOS/nixpkgs/issues/585085
+  qtWrapperArgs = [
+    "--set"
+    "QML_DISABLE_DISK_CACHE"
+    "1"
+  ];
+
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
     mkdir $out/Applications $out/bin
     mv app/Moonlight.app $out/Applications
