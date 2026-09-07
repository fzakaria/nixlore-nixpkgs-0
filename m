From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strongswan{NM,TNC,TPM}: disable auto-updates
Date: Mon, 07 Sep 2026 18:25:59 +0000
Message-ID: <560980.patch.3230726f8815@nixpkgs.nixlore.dev>
In-Reply-To: <560980@nixpkgs.nixlore.dev>
References: <560980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560980/commits/3230726f88158ce170e3a22d36dc6e4f16d4632b
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/strongswanNM/package.nix  | 11 +++++++++++
 pkgs/by-name/st/strongswanTNC/package.nix | 11 +++++++++++
 pkgs/by-name/st/strongswanTPM/package.nix | 11 +++++++++++
 pkgs/top-level/all-packages.nix           |  4 ----
 4 files changed, 33 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/st/strongswanNM/package.nix
 create mode 100644 pkgs/by-name/st/strongswanTNC/package.nix
 create mode 100644 pkgs/by-name/st/strongswanTPM/package.nix

diff --git a/pkgs/by-name/st/strongswanNM/package.nix b/pkgs/by-name/st/strongswanNM/package.nix
new file mode 100644
index 000000000000..86eedf142258
--- /dev/null
+++ b/pkgs/by-name/st/strongswanNM/package.nix
@@ -0,0 +1,11 @@
+{
+  strongswan,
+  ...
+}@args:
+# nixpkgs-update: no auto update
+strongswan.override (
+  {
+    enableNetworkManager = true;
+  }
+  // removeAttrs args [ "strongswan" ]
+)
diff --git a/pkgs/by-name/st/strongswanTNC/package.nix b/pkgs/by-name/st/strongswanTNC/package.nix
new file mode 100644
index 000000000000..143348634cad
--- /dev/null
+++ b/pkgs/by-name/st/strongswanTNC/package.nix
@@ -0,0 +1,11 @@
+{
+  strongswan,
+  ...
+}@args:
+# nixpkgs-update: no auto update
+strongswan.override (
+  {
+    enableTNC = true;
+  }
+  // removeAttrs args [ "strongswan" ]
+)
diff --git a/pkgs/by-name/st/strongswanTPM/package.nix b/pkgs/by-name/st/strongswanTPM/package.nix
new file mode 100644
index 000000000000..0ed365ad4ce1
--- /dev/null
+++ b/pkgs/by-name/st/strongswanTPM/package.nix
@@ -0,0 +1,11 @@
+{
+  strongswan,
+  ...
+}@args:
+# nixpkgs-update: no auto update
+strongswan.override (
+  {
+    enableTPM2 = true;
+  }
+  // removeAttrs args [ "strongswan" ]
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c993a8426386..9b1878c9c17d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2873,10 +2873,6 @@ with pkgs;
 
   stutter = haskell.lib.compose.justStaticExecutables haskellPackages.stutter;
 
-  strongswanTNC = strongswan.override { enableTNC = true; };
-  strongswanTPM = strongswan.override { enableTPM2 = true; };
-  strongswanNM = strongswan.override { enableNetworkManager = true; };
-
   stylish-haskell = haskell.lib.compose.justStaticExecutables haskellPackages.stylish-haskell;
 
   su = shadow.su;
