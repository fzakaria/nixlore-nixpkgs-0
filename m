From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/26] mercurial: fix forced system deps build
Date: Tue, 30 Jun 2026 15:52:20 +0000
Message-ID: <537108.patch.ef5037eb7b95@nixpkgs.nixlore.dev>
In-Reply-To: <537108@nixpkgs.nixlore.dev>
References: <537108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537108/commits/ef5037eb7b9500d3c32b0206e6c45f88da6d1804
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mercurial/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/mercurial/package.nix b/pkgs/by-name/me/mercurial/package.nix
index badad6378c51..76f3e605ddbb 100644
--- a/pkgs/by-name/me/mercurial/package.nix
+++ b/pkgs/by-name/me/mercurial/package.nix
@@ -11,6 +11,7 @@
   cargo,
   rustPlatform,
   rustc,
+  pkg-config,
   fullBuild ? false,
   gitSupport ? fullBuild,
   guiSupport ? fullBuild,
@@ -24,6 +25,7 @@
   git,
   cacert,
   gnupg,
+  zstd,
 }:
 
 let
@@ -83,8 +85,14 @@ let
       rustPlatform.cargoSetupHook
       cargo
       rustc
+      pkg-config
+    ];
+    buildInputs = [
+      docutils
+    ]
+    ++ lib.optionals rustSupport [
+      zstd
     ];
-    buildInputs = [ docutils ];
 
     makeFlags = [ "PREFIX=$(out)" ] ++ lib.optional rustSupport "PURE=--rust";
 
