From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xtrans: fix darwin fortify crash in xorg-server
Date: Sat, 22 Aug 2026 00:05:38 +0000
Message-ID: <555241.patch.1cb8bb2f20bf@nixpkgs.nixlore.dev>
In-Reply-To: <555241@nixpkgs.nixlore.dev>
References: <555241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555241/commits/1cb8bb2f20bfe83b61a48f7d3bb6a6a34685d2cb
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
