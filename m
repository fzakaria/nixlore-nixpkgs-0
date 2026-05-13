From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jabcode-writer: migrate override to by-name
Date: Wed, 13 May 2026 18:29:31 +0000
Message-ID: <519876.patch.096389f950a1@nixpkgs.nixlore.dev>
In-Reply-To: <519876@nixpkgs.nixlore.dev>
References: <519876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519876/commits/096389f950a11e212ed928437927bbc4e40149b3
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jabcode-writer/package.nix | 11 +++++++++++
 pkgs/top-level/all-packages.nix            |  4 ----
 2 files changed, 11 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/ja/jabcode-writer/package.nix

diff --git a/pkgs/by-name/ja/jabcode-writer/package.nix b/pkgs/by-name/ja/jabcode-writer/package.nix
new file mode 100644
index 000000000000..b00dc52937b0
--- /dev/null
+++ b/pkgs/by-name/ja/jabcode-writer/package.nix
@@ -0,0 +1,11 @@
+{
+  jabcode,
+  ...
+}@args:
+
+jabcode.override (
+  {
+    subproject = "writer";
+  }
+  // removeAttrs args [ "jabcode" ]
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 151683a8a620..25ea003fe4a7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9530,10 +9530,6 @@ with pkgs;
     callPackages ../applications/graphics/inkscape/extensions.nix { }
   );
 
-  jabcode-writer = jabcode.override {
-    subproject = "writer";
-  };
-
   jabcode-reader = jabcode.override {
     subproject = "reader";
   };
