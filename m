From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] _86box-with-roms: migrate variant to by-name and preserve backwards compatibility for downstream users
Date: Fri, 30 Oct 2026 12:25:38 +0000
Message-ID: <580958.patch.666c6442851a@nixpkgs.nixlore.dev>
In-Reply-To: <580958@nixpkgs.nixlore.dev>
References: <580958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580958/commits/666c6442851a953b45b0b1d9059dc9e7cc8450a7
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_8/_86box-with-roms/package.nix | 12 ++++++++++++
 pkgs/top-level/all-packages.nix              |  5 -----
 2 files changed, 12 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/_8/_86box-with-roms/package.nix

diff --git a/pkgs/by-name/_8/_86box-with-roms/package.nix b/pkgs/by-name/_8/_86box-with-roms/package.nix
new file mode 100644
index 000000000000..4acbc831c437
--- /dev/null
+++ b/pkgs/by-name/_8/_86box-with-roms/package.nix
@@ -0,0 +1,12 @@
+{
+  _86box,
+  ...
+}@args:
+
+_86box.override (
+  {
+    unfreeEnableRoms = true;
+    unfreeEnableDiscord = true;
+  }
+  // removeAttrs args [ "_86box" ]
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 91340d1eaaca..f3fe62671bcb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1079,11 +1079,6 @@ with pkgs;
 
   ### APPLICATIONS/EMULATORS
 
-  _86box-with-roms = _86box.override {
-    unfreeEnableRoms = true;
-    unfreeEnableDiscord = true;
-  };
-
   box64 = callPackage ../applications/emulators/box64 {
     hello-x86_64 = if stdenv.hostPlatform.isx86_64 then hello else pkgsCross.gnu64.hello;
   };
