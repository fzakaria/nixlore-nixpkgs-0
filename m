From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] noto-fonts-cjk-sans-static: migrate to by-name
Date: Sun, 12 Apr 2026 21:44:44 +0000
Message-ID: <509389.patch.76290dd375c6@nixpkgs.nixlore.dev>
In-Reply-To: <509389@nixpkgs.nixlore.dev>
References: <509389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509389/commits/76290dd375c655ad4d3b87f09b3aa876b4cbf4f2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noto-fonts-cjk-sans-static/package.nix | 7 +++++++
 pkgs/top-level/all-packages.nix                        | 4 ----
 2 files changed, 7 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/no/noto-fonts-cjk-sans-static/package.nix

diff --git a/pkgs/by-name/no/noto-fonts-cjk-sans-static/package.nix b/pkgs/by-name/no/noto-fonts-cjk-sans-static/package.nix
new file mode 100644
index 000000000000..5fc5371456c6
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts-cjk-sans-static/package.nix
@@ -0,0 +1,7 @@
+{
+  noto-fonts-cjk-sans,
+}:
+
+noto-fonts-cjk-sans.override {
+  static = true;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e843cb61f031..3c6f087ebb09 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9043,10 +9043,6 @@ with pkgs;
 
   mplus-outline-fonts = recurseIntoAttrs (callPackage ../data/fonts/mplus-outline-fonts { });
 
-  noto-fonts-cjk-sans-static = callPackage ../by-name/no/noto-fonts-cjk-sans/package.nix {
-    static = true;
-  };
-
   openmoji-color = callPackage ../data/fonts/openmoji { fontFormats = [ "glyf_colr_0" ]; };
 
   openmoji-black = callPackage ../data/fonts/openmoji { fontFormats = [ "glyf" ]; };
