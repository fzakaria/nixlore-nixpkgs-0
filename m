From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lima-full: init at 2.0.3
Date: Fri, 06 Mar 2026 17:56:18 +0000
Message-ID: <497285.patch.87097ac15ee2@nixpkgs.nixlore.dev>
In-Reply-To: <497285@nixpkgs.nixlore.dev>
References: <497285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497285/commits/87097ac15ee2d159b93ab2df60ec569da38d88af
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1509c61621d0a8d88fd960976e9934de12194a55)
---
 pkgs/by-name/co/colima/package.nix    | 6 ++----
 pkgs/by-name/li/lima-full/package.nix | 7 +++++++
 pkgs/by-name/li/lima/package.nix      | 2 +-
 3 files changed, 10 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/li/lima-full/package.nix

diff --git a/pkgs/by-name/co/colima/package.nix b/pkgs/by-name/co/colima/package.nix
index 8a9f01c4955e..62349cb135f5 100644
--- a/pkgs/by-name/co/colima/package.nix
+++ b/pkgs/by-name/co/colima/package.nix
@@ -5,7 +5,7 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
-  lima,
+  lima-full,
   makeWrapper,
   procps,
   qemu,
@@ -62,9 +62,7 @@ buildGoModule rec {
       --prefix PATH : ${
         lib.makeBinPath [
           # Suppress warning on `colima start`: https://github.com/abiosoft/colima/issues/1333
-          (lima.override {
-            withAdditionalGuestAgents = true;
-          })
+          lima-full
           qemu
         ]
       }
diff --git a/pkgs/by-name/li/lima-full/package.nix b/pkgs/by-name/li/lima-full/package.nix
new file mode 100644
index 000000000000..e72b02fd668c
--- /dev/null
+++ b/pkgs/by-name/li/lima-full/package.nix
@@ -0,0 +1,7 @@
+{
+  lima,
+}:
+
+lima.override {
+  withAdditionalGuestAgents = true;
+}
diff --git a/pkgs/by-name/li/lima/package.nix b/pkgs/by-name/li/lima/package.nix
index 219c9db2842d..3dc140d172e7 100644
--- a/pkgs/by-name/li/lima/package.nix
+++ b/pkgs/by-name/li/lima/package.nix
@@ -22,7 +22,7 @@
 }:
 
 buildGoModule (finalAttrs: {
-  pname = "lima";
+  pname = "lima" + lib.optionalString withAdditionalGuestAgents "-full";
 
   inherit (callPackage ./source.nix { }) version src vendorHash;
 
