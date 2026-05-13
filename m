From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jabcode-reader: migrate override to by-name
Date: Wed, 13 May 2026 18:29:32 +0000
Message-ID: <519876.patch.3b45fa330b03@nixpkgs.nixlore.dev>
In-Reply-To: <519876@nixpkgs.nixlore.dev>
References: <519876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519876/commits/3b45fa330b033b873778a221c94e14b0c03a53ee
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jabcode-reader/package.nix | 11 +++++++++++
 pkgs/top-level/all-packages.nix            |  4 ----
 2 files changed, 11 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/ja/jabcode-reader/package.nix

diff --git a/pkgs/by-name/ja/jabcode-reader/package.nix b/pkgs/by-name/ja/jabcode-reader/package.nix
new file mode 100644
index 000000000000..f3dc305e0f6e
--- /dev/null
+++ b/pkgs/by-name/ja/jabcode-reader/package.nix
@@ -0,0 +1,11 @@
+{
+  jabcode,
+  ...
+}@args:
+
+jabcode.override (
+  {
+    subproject = "reader";
+  }
+  // removeAttrs args [ "jabcode" ]
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 25ea003fe4a7..6ff4acf5b272 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9530,10 +9530,6 @@ with pkgs;
     callPackages ../applications/graphics/inkscape/extensions.nix { }
   );
 
-  jabcode-reader = jabcode.override {
-    subproject = "reader";
-  };
-
   jackmix_jack1 = jackmix.override { jack = jack1; };
 
   inherit (callPackage ../applications/networking/cluster/k3s { })
