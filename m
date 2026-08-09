From: "Souheab" <souheab@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] imlib2Full: migrate to by-name
Date: Sun, 09 Aug 2026 00:47:05 +0000
Message-ID: <550659.patch.1deeb5236f1b@nixpkgs.nixlore.dev>
In-Reply-To: <550659@nixpkgs.nixlore.dev>
References: <550659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550659/commits/1deeb5236f1b103b7924546bd56658dd9c0d8b63
X-GitHub-Login: Souheab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imlib2Full/package.nix | 12 ++++++++++++
 pkgs/top-level/all-packages.nix        | 10 ----------
 2 files changed, 12 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/by-name/im/imlib2Full/package.nix

diff --git a/pkgs/by-name/im/imlib2Full/package.nix b/pkgs/by-name/im/imlib2Full/package.nix
new file mode 100644
index 000000000000..2c870e05e55b
--- /dev/null
+++ b/pkgs/by-name/im/imlib2Full/package.nix
@@ -0,0 +1,12 @@
+{ imlib2, stdenv }:
+
+imlib2.override {
+  # Compilation error on Darwin with librsvg. For more information see:
+  # https://github.com/NixOS/nixpkgs/pull/166452#issuecomment-1090725613
+  svgSupport = !stdenv.hostPlatform.isDarwin;
+  heifSupport = !stdenv.hostPlatform.isDarwin;
+  webpSupport = true;
+  jxlSupport = true;
+  psSupport = true;
+  j2kSupport = true;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c9f8247ad8cd..efa75c9b2a48 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5883,16 +5883,6 @@ with pkgs;
 
   idasen = with python3Packages; toPythonApplication idasen;
 
-  imlib2Full = imlib2.override {
-    # Compilation error on Darwin with librsvg. For more information see:
-    # https://github.com/NixOS/nixpkgs/pull/166452#issuecomment-1090725613
-    svgSupport = !stdenv.hostPlatform.isDarwin;
-    heifSupport = !stdenv.hostPlatform.isDarwin;
-    webpSupport = true;
-    jxlSupport = true;
-    psSupport = true;
-    j2kSupport = true;
-  };
   imlib2-nox = imlib2.override {
     x11Support = false;
   };
