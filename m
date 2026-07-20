From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xtrans: fix darwin fortify crash in xorg-server
Date: Mon, 20 Jul 2026 00:31:07 +0000
Message-ID: <543662.patch.55e07b59cb88@nixpkgs.nixlore.dev>
In-Reply-To: <543662@nixpkgs.nixlore.dev>
References: <543662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543662/commits/55e07b59cb888a4e4eb395a9773761de84bb275f
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xt/xtrans/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/xt/xtrans/package.nix b/pkgs/by-name/xt/xtrans/package.nix
index f5b69cdf854d..5f6a4b9b7eaa 100644
--- a/pkgs/by-name/xt/xtrans/package.nix
+++ b/pkgs/by-name/xt/xtrans/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   pkg-config,
   writeScript,
   testers,
@@ -15,6 +16,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-+q/qFmvyRRoXPZ1ZM1KUDsZAQUXF0dpcITQjzk01npI=";
   };
 
+  patches = [
+    # fix darwin crashes with fortify when using launchctl socket activation
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/xorg/lib/libxtrans/-/commit/79f6b0bfe2170496e8c37626043d009f4cd3f1e1.patch";
+      hash = "sha256-Y8QY1yAiOI/rSNi71/Qhsn6UEql556/pS2av7+vmGQA=";
+    })
+  ];
+
   strictDeps = true;
 
   nativeBuildInputs = [ pkg-config ];
