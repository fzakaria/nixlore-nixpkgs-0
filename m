From: "Kan-Ru Chen" <kanru@kanru.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] msitools: add kanru to maintiners; fix test
Date: Mon, 02 Nov 2026 14:05:01 +0000
Message-ID: <582240.patch.40b4aafb0ca8@nixpkgs.nixlore.dev>
In-Reply-To: <582240@nixpkgs.nixlore.dev>
References: <582240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582240/commits/40b4aafb0ca87bf1358e9eb1898904dc76500f31
X-GitHub-Login: kanru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/msitools/package.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ms/msitools/package.nix b/pkgs/by-name/ms/msitools/package.nix
index 91adf8096d03..de98fc9e1f7b 100644
--- a/pkgs/by-name/ms/msitools/package.nix
+++ b/pkgs/by-name/ms/msitools/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch2,
   meson,
   ninja,
   vala,
@@ -44,6 +45,15 @@ stdenv.mkDerivation rec {
     bzip2
   ];
 
+  patches = [
+    # Cherry-picked from upstream to fix test failure. Drop for ver >= 0.106
+    (fetchpatch2 {
+      name = "libmsi-open-0-byte-streams-with-libgsf-1.14.59.patch";
+      url = "https://gitlab.gnome.org/GNOME/msitools/-/commit/fc2daea77a1186a946304c930727223333266a1b.patch?full_index=1";
+      hash = "sha256-SomD7V5pb8Ai9io7FLS7W3MnqsRxMsPwLlNVBwmgerY=";
+    })
+  ];
+
   # WiX tests fail on darwin
   doCheck = !stdenv.hostPlatform.isDarwin;
 
@@ -67,7 +77,10 @@ stdenv.mkDerivation rec {
       # Tools
       gpl2Plus
     ];
-    maintainers = with lib.maintainers; [ PlushBeaver ];
+    maintainers = with lib.maintainers; [
+      kanru
+      PlushBeaver
+    ];
     platforms = lib.platforms.unix;
   };
 }
