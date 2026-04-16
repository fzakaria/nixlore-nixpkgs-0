From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnuplot_qt: fix withCaca = true breakage using removeAttrs;
Date: Thu, 16 Apr 2026 12:55:19 +0000
Message-ID: <510583.patch.2b50fc9609b9@nixpkgs.nixlore.dev>
In-Reply-To: <510583@nixpkgs.nixlore.dev>
References: <510583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510583/commits/2b50fc9609b96d0157e252da00750a0f9f512aaf
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnuplot_qt/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gn/gnuplot_qt/package.nix b/pkgs/by-name/gn/gnuplot_qt/package.nix
index dc503dd2a923..d5da017e7634 100644
--- a/pkgs/by-name/gn/gnuplot_qt/package.nix
+++ b/pkgs/by-name/gn/gnuplot_qt/package.nix
@@ -1,7 +1,12 @@
 {
   gnuplot,
-}:
+  ...
+}@args:
 
-gnuplot.override {
-  withQt = true;
-}
+gnuplot.override (
+  {
+    withQt = true;
+    withWxGTK = false; # Explicitly prevent dual-GUI bloat
+  }
+  // removeAttrs args [ "gnuplot" ]
+)
