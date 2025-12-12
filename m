From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xf86-input-cmt: rename from xf86_input_cmt to fit package naming conventions
Date: Fri, 12 Dec 2025 22:56:40 +0000
Message-ID: <470275.patch.b44ad3bd5895@nixpkgs.nixlore.dev>
In-Reply-To: <470275@nixpkgs.nixlore.dev>
References: <470275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470275/commits/b44ad3bd58950ef2159dad3c568454647dd151b2
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/hardware/cmt.nix |  2 +-
 pkgs/by-name/xf/xf86-input-cmt/package.nix  | 48 +++++++++++++++++++++
 pkgs/by-name/xf/xf86_input_cmt/package.nix  | 48 ---------------------
 pkgs/top-level/aliases.nix                  |  1 +
 4 files changed, 50 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/by-name/xf/xf86-input-cmt/package.nix
 delete mode 100644 pkgs/by-name/xf/xf86_input_cmt/package.nix

diff --git a/nixos/modules/services/x11/hardware/cmt.nix b/nixos/modules/services/x11/hardware/cmt.nix
index 23f07e5de06e..ca636fdb73fe 100644
--- a/nixos/modules/services/x11/hardware/cmt.nix
+++ b/nixos/modules/services/x11/hardware/cmt.nix
@@ -85,7 +85,7 @@ in
 
   config = mkIf cfg.enable {
 
-    services.xserver.modules = [ pkgs.xf86_input_cmt ];
+    services.xserver.modules = [ pkgs.xf86-input-cmt ];
 
     environment.etc = {
       "${etcPath}/40-touchpad-cmt.conf" = {
diff --git a/pkgs/by-name/xf/xf86-input-cmt/package.nix b/pkgs/by-name/xf/xf86-input-cmt/package.nix
new file mode 100644
index 000000000000..057da069fb0b
--- /dev/null
+++ b/pkgs/by-name/xf/xf86-input-cmt/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  xorgserver,
+  xorgproto,
+  utilmacros,
+  libgestures,
+  libevdevc,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "xf86-input-cmt";
+  version = "2.0.2";
+  src = fetchFromGitHub {
+    owner = "hugegreenbug";
+    repo = "xf86-input-cmt";
+    rev = "v${version}";
+    sha256 = "1cnwf518nc0ybc1r3rsgc1gcql1k3785khffv0i4v3akrm9wdw98";
+  };
+
+  postPatch = ''
+    patchShebangs ./apply_patches.sh
+    ./apply_patches.sh
+  '';
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    xorgserver
+    xorgproto
+    utilmacros
+    libgestures
+    libevdevc
+  ];
+
+  configureFlags = [
+    "--with-sdkdir=${placeholder "out"}"
+  ];
+
+  meta = {
+    description = "Chromebook touchpad driver";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.linux;
+    homepage = "https://www.github.com/hugegreenbug/xf86-input-cmt";
+    maintainers = with lib.maintainers; [ kcalvinalvin ];
+  };
+}
diff --git a/pkgs/by-name/xf/xf86_input_cmt/package.nix b/pkgs/by-name/xf/xf86_input_cmt/package.nix
deleted file mode 100644
index 057da069fb0b..000000000000
--- a/pkgs/by-name/xf/xf86_input_cmt/package.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  xorgserver,
-  xorgproto,
-  utilmacros,
-  libgestures,
-  libevdevc,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "xf86-input-cmt";
-  version = "2.0.2";
-  src = fetchFromGitHub {
-    owner = "hugegreenbug";
-    repo = "xf86-input-cmt";
-    rev = "v${version}";
-    sha256 = "1cnwf518nc0ybc1r3rsgc1gcql1k3785khffv0i4v3akrm9wdw98";
-  };
-
-  postPatch = ''
-    patchShebangs ./apply_patches.sh
-    ./apply_patches.sh
-  '';
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    xorgserver
-    xorgproto
-    utilmacros
-    libgestures
-    libevdevc
-  ];
-
-  configureFlags = [
-    "--with-sdkdir=${placeholder "out"}"
-  ];
-
-  meta = {
-    description = "Chromebook touchpad driver";
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.linux;
-    homepage = "https://www.github.com/hugegreenbug/xf86-input-cmt";
-    maintainers = with lib.maintainers; [ kcalvinalvin ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 55ae9d9c4cbc..6889d161b128 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1696,6 +1696,7 @@ mapAliases {
   xbrightness = throw "'xbrightness' has been removed as it is unmaintained"; # Added 2025-08-28
   xbursttools = throw "'xbursttools' has been removed as it is broken and unmaintained upstream."; # Added 2025-06-12
   xdragon = throw "'xdragon' has been renamed to/replaced by 'dragon-drop'"; # Converted to throw 2025-10-27
+  xf86_input_cmt = xf86-input-cmt; # Added 2025-12-12
   xflux = throw "'xflux' has been removed as it was unmaintained"; # Added 2025-08-22
   xflux-gui = throw "'xflux-gui' has been removed as it was unmaintained"; # Added 2025-08-22
   xinput_calibrator = xinput-calibrator; # Added 2025-08-28
