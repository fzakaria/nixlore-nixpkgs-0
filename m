From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nwjs-sdk: migrate to by-name
Date: Sun, 16 Nov 2025 14:36:14 +0000
Message-ID: <462257.patch.ae9504f0db25@nixpkgs.nixlore.dev>
In-Reply-To: <462257@nixpkgs.nixlore.dev>
References: <462257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462257/commits/ae9504f0db25e6257ade4c0e397bf424e837b5b0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nw/nwjs-sdk/package.nix | 11 +++++++++++
 pkgs/top-level/all-packages.nix      |  4 ----
 2 files changed, 11 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/nw/nwjs-sdk/package.nix

diff --git a/pkgs/by-name/nw/nwjs-sdk/package.nix b/pkgs/by-name/nw/nwjs-sdk/package.nix
new file mode 100644
index 000000000000..291e1cdedd07
--- /dev/null
+++ b/pkgs/by-name/nw/nwjs-sdk/package.nix
@@ -0,0 +1,11 @@
+{
+  nwjs,
+  ...
+}@args:
+
+nwjs.override (
+  {
+    sdk = true;
+  }
+  // removeAttrs args [ "nwjs" ]
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b65ae7a260fd..b1ed9622797c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5731,10 +5731,6 @@ with pkgs;
     _7zz = _7zz-rar;
   };
 
-  nwjs-sdk = callPackage ../development/tools/nwjs {
-    sdk = true;
-  };
-
   obelisk = callPackage ../development/tools/ocaml/obelisk { menhir = ocamlPackages.menhir; };
 
   openai = with python3Packages; toPythonApplication openai;
