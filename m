From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ytermusic: fix build with system sqlite
Date: Tue, 10 Nov 2026 06:38:18 +0000
Message-ID: <585942.patch.2e336f7fe27d@nixpkgs.nixlore.dev>
In-Reply-To: <585942@nixpkgs.nixlore.dev>
References: <585942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585942/commits/2e336f7fe27d7b1312bb8e9d30cd1048250495cb
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/ytermusic/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/yt/ytermusic/package.nix b/pkgs/by-name/yt/ytermusic/package.nix
index 99725c45c0bf..a1466aa7f22c 100644
--- a/pkgs/by-name/yt/ytermusic/package.nix
+++ b/pkgs/by-name/yt/ytermusic/package.nix
@@ -5,6 +5,7 @@
   lib,
   openssl,
   pkg-config,
+  sqlite,
   gitMinimal,
   rustPlatform,
   writeShellScript,
@@ -41,6 +42,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
     alsa-lib
     dbus
+    sqlite
   ];
 
   passthru.updateScript = writeShellScript "update-script" ''
