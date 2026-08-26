From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] gerbera-full: init at 3.2.1
Date: Wed, 26 Aug 2026 13:40:21 +0000
Message-ID: <556738.patch.10afa9dcc64f@nixpkgs.nixlore.dev>
In-Reply-To: <556738@nixpkgs.nixlore.dev>
References: <556738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556738/commits/10afa9dcc64f5643e3c9f62e3276093d7d5d020f
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gerbera-full/package.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/by-name/ge/gerbera-full/package.nix

diff --git a/pkgs/by-name/ge/gerbera-full/package.nix b/pkgs/by-name/ge/gerbera-full/package.nix
new file mode 100644
index 000000000000..523a8db60022
--- /dev/null
+++ b/pkgs/by-name/ge/gerbera-full/package.nix
@@ -0,0 +1,24 @@
+# gerbera with all dependencies enabled
+# mainly to make sure all optional dependencies work
+{ gerbera }:
+(gerbera.override {
+  enableAvcodec = true;
+  enableCurl = true;
+  enableDuktape = true;
+  enableExiv2 = true;
+  enableFFmpegThumbnailer = true;
+  enableInotifyTools = true;
+  enableLibexif = true;
+  enableLibmagic = true;
+  enableLibmatroska = true;
+  enableMysql = true;
+  enablePgsql = true;
+  enableTaglib = true;
+  enableWavPack = true;
+  enableZip = true;
+}).overrideAttrs
+  (prevAttrs: {
+    meta = prevAttrs.meta // {
+      description = prevAttrs.meta.description + " (with all optional dependencies enabled)";
+    };
+  })
