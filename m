From: "abc12345d" <44512722+abc12345d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inkycap: fix build with system libs
Date: Sat, 14 Nov 2026 23:56:23 +0000
Message-ID: <588400.patch.6c0389d46e02@nixpkgs.nixlore.dev>
In-Reply-To: <588400@nixpkgs.nixlore.dev>
References: <588400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588400/commits/6c0389d46e024314a4b6a7db6e411b632decd087
X-GitHub-Login: abc12345d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inkycap/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/in/inkycap/package.nix b/pkgs/by-name/in/inkycap/package.nix
index 0378d0eea250..2327c3f8f566 100644
--- a/pkgs/by-name/in/inkycap/package.nix
+++ b/pkgs/by-name/in/inkycap/package.nix
@@ -14,6 +14,9 @@
   tinymist,
   webkitgtk_4_1,
   wrapGAppsHook4,
+  openssl,
+  libgit2,
+  sqlite,
 }:
 
 let
@@ -59,6 +62,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libayatana-appindicator
     libsecret
     webkitgtk_4_1
+    openssl
+    sqlite
+    libgit2
   ];
 
   postPatch = ''
