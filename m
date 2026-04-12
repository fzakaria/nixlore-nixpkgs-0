From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] noto-fonts-cjk-serif-static: migrate to by-name
Date: Sun, 12 Apr 2026 21:44:43 +0000
Message-ID: <509389.patch.9fe43976a252@nixpkgs.nixlore.dev>
In-Reply-To: <509389@nixpkgs.nixlore.dev>
References: <509389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509389/commits/9fe43976a2529430cda32408c55f2f36e8926ef9
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noto-fonts-cjk-serif-static/package.nix | 7 +++++++
 pkgs/top-level/all-packages.nix                         | 4 ----
 2 files changed, 7 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/no/noto-fonts-cjk-serif-static/package.nix

diff --git a/pkgs/by-name/no/noto-fonts-cjk-serif-static/package.nix b/pkgs/by-name/no/noto-fonts-cjk-serif-static/package.nix
new file mode 100644
index 000000000000..2387e62f3775
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts-cjk-serif-static/package.nix
@@ -0,0 +1,7 @@
+{
+  noto-fonts-cjk-serif,
+}:
+
+noto-fonts-cjk-serif.override {
+  static = true;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 03e4969a34ea..e843cb61f031 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9043,10 +9043,6 @@ with pkgs;
 
   mplus-outline-fonts = recurseIntoAttrs (callPackage ../data/fonts/mplus-outline-fonts { });
 
-  noto-fonts-cjk-serif-static = callPackage ../by-name/no/noto-fonts-cjk-serif/package.nix {
-    static = true;
-  };
-
   noto-fonts-cjk-sans-static = callPackage ../by-name/no/noto-fonts-cjk-sans/package.nix {
     static = true;
   };
