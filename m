From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnupgMinimal: migrate overrides to by-name
Date: Mon, 09 Nov 2026 20:46:43 +0000
Message-ID: <585683.patch.183f9c7cde8e@nixpkgs.nixlore.dev>
In-Reply-To: <585683@nixpkgs.nixlore.dev>
References: <585683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585683/commits/183f9c7cde8e02fa53c277c1fbc7ad9ae11a494b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnupgMinimal/package.nix | 8 ++++++++
 pkgs/top-level/all-packages.nix          | 5 -----
 2 files changed, 8 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnupgMinimal/package.nix

diff --git a/pkgs/by-name/gn/gnupgMinimal/package.nix b/pkgs/by-name/gn/gnupgMinimal/package.nix
new file mode 100644
index 000000000000..cb2d3b584dee
--- /dev/null
+++ b/pkgs/by-name/gn/gnupgMinimal/package.nix
@@ -0,0 +1,8 @@
+{
+  gnupg,
+}:
+
+gnupg.override {
+  enableMinimal = true;
+  guiSupport = false;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 934b8d5b8651..9d8559b704bb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1951,11 +1951,6 @@ with pkgs;
 
   gnupg1 = gnupg1compat; # use config.packageOverrides if you prefer original gnupg1
 
-  gnupgMinimal = gnupg.override {
-    enableMinimal = true;
-    guiSupport = false;
-  };
-
   inherit (callPackage ../development/tools/godot { })
     godot3
     godot3-export-templates
