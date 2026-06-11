From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zen-browser: init at 1.19.5b
Date: Thu, 11 Jun 2026 13:34:59 +0000
Message-ID: <530731.patch.1c4fd8722048@nixpkgs.nixlore.dev>
In-Reply-To: <530731@nixpkgs.nixlore.dev>
References: <530731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530731/commits/1c4fd87220485f1b1f6e265acae18abd1af971d9
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix       | 4 ++++
 pkgs/top-level/all-packages.nix | 4 ++++
 2 files changed, 8 insertions(+)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5b17b838e343..a910568e273b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1851,6 +1851,10 @@ in
   yggdrasil = runTest ./yggdrasil.nix;
   your_spotify = runTest ./your_spotify.nix;
   zammad = runTest ./zammad.nix;
+  zen-browser = runTest {
+    imports = [ ./firefox.nix ];
+    _module.args.firefoxPackage = pkgs.zen-browser;
+  };
   zenohd = runTest ./zenohd.nix;
   zeronet-conservancy = runTest ./zeronet-conservancy.nix;
   zfs = import ./zfs.nix { inherit system pkgs runTest; };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8944205f1b1f..c84a1fe4dc50 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10159,6 +10159,10 @@ with pkgs;
 
   zed-editor-fhs = zed-editor.fhs;
 
+  zen-browser = (wrapFirefox zen-browser-unwrapped { }) // {
+    strictDeps = true;
+  };
+
   zynaddsubfx-fltk = zynaddsubfx.override {
     guiModule = "fltk";
   };
