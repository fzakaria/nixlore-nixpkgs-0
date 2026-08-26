From: "Username404-59" <w.iron.zombie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] profile-sync-daemon: 6.50 -> 6.55
Date: Wed, 26 Aug 2026 22:57:27 +0000
Message-ID: <556852.patch.1a3e21d3439f@nixpkgs.nixlore.dev>
In-Reply-To: <556852@nixpkgs.nixlore.dev>
References: <556852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556852/commits/1a3e21d3439f3885fddad1f89052d6854a5fab1e
X-GitHub-Login: Username404-59
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/desktops/profile-sync-daemon.nix | 16 ---------
 .../pr/profile-sync-daemon/package.nix        | 35 +++++++++++++++----
 2 files changed, 29 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/services/desktops/profile-sync-daemon.nix b/nixos/modules/services/desktops/profile-sync-daemon.nix
index 4dccffc6debe..3a046b5da0d7 100644
--- a/nixos/modules/services/desktops/profile-sync-daemon.nix
+++ b/nixos/modules/services/desktops/profile-sync-daemon.nix
@@ -39,14 +39,6 @@ in
             description = "Profile Sync daemon";
             wants = [ "psd-resync.service" ];
             wantedBy = [ "default.target" ];
-            path = with pkgs; [
-              rsync
-              kmod
-              gawk
-              net-tools
-              util-linux
-              profile-sync-daemon
-            ];
             unitConfig = {
               RequiresMountsFor = [ "/home/" ];
             };
@@ -65,14 +57,6 @@ in
             wants = [ "psd-resync.timer" ];
             partOf = [ "psd.service" ];
             wantedBy = [ "default.target" ];
-            path = with pkgs; [
-              rsync
-              kmod
-              gawk
-              net-tools
-              util-linux
-              profile-sync-daemon
-            ];
             serviceConfig = {
               Type = "oneshot";
               ExecStart = "${pkgs.profile-sync-daemon}/bin/profile-sync-daemon resync";
diff --git a/pkgs/by-name/pr/profile-sync-daemon/package.nix b/pkgs/by-name/pr/profile-sync-daemon/package.nix
index c5117b370235..64dfc2ae3820 100644
--- a/pkgs/by-name/pr/profile-sync-daemon/package.nix
+++ b/pkgs/by-name/pr/profile-sync-daemon/package.nix
@@ -2,31 +2,54 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  makeWrapper,
   util-linux,
   coreutils,
+  rsync,
+  kmod,
+  gawk,
+  net-tools,
+  fuse3,
+  fuse-overlayfs,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "profile-sync-daemon";
-  version = "6.50";
+  version = "6.55";
 
   src = fetchFromGitHub {
     owner = "graysky2";
     repo = "profile-sync-daemon";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Wb9YLxuu9i9s/Y6trz5NZDU9WRywe3138cp5Q2gWbxM=";
+    hash = "sha256-obbPAcHX3o8avAQROO97weZ+3/eOZ4tafNx9ri09DNA=";
   };
 
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  buildInputs = [
+    rsync
+    kmod
+    gawk
+    net-tools
+    util-linux
+    fuse3
+    fuse-overlayfs
+  ];
+
   installPhase = ''
     PREFIX=\"\" DESTDIR=$out make install
     substituteInPlace $out/bin/profile-sync-daemon \
-      --replace "/usr/" "$out/" \
-      --replace "sudo " "/run/wrappers/bin/sudo "
+      --replace-fail "/usr/" "$out/" \
+      --replace-fail "sudo " "/run/wrappers/bin/sudo "
     # $HOME detection fails (and is unnecessary)
     sed -i '/^HOME/d' $out/bin/profile-sync-daemon
     substituteInPlace $out/bin/psd-overlay-helper \
-      --replace "PATH=/usr/bin:/bin" "PATH=${util-linux.bin}/bin:${coreutils}/bin" \
-      --replace "sudo " "/run/wrappers/bin/sudo "
+      --replace-fail "PATH=/usr/bin:/bin" "PATH=${util-linux.bin}/bin:${coreutils}/bin" \
+      --replace-fail "sudo " "/run/wrappers/bin/sudo "
+    wrapProgram $out/bin/profile-sync-daemon \
+      --prefix PATH : ${lib.makeBinPath finalAttrs.buildInputs}
   '';
 
   meta = {
