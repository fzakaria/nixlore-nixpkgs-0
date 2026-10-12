From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/48] libei: rely on Python environment splicing
Date: Mon, 12 Oct 2026 05:03:24 +0000
Message-ID: <573073.patch.1232e0acebb3@nixpkgs.nixlore.dev>
In-Reply-To: <573073@nixpkgs.nixlore.dev>
References: <573073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573073/commits/1232e0acebb3853608399dae699d61642afa728b
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libei/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libei/package.nix b/pkgs/by-name/li/libei/package.nix
index 24630a775a9c..c697eae799d4 100644
--- a/pkgs/by-name/li/libei/package.nix
+++ b/pkgs/by-name/li/libei/package.nix
@@ -13,7 +13,7 @@
   protobufc,
   systemdSupport ? stdenv.hostPlatform.isLinux,
   systemdLibs,
-  buildPackages,
+  python3,
   epoll-shim,
   basu,
   evdev-proto,
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     pkg-config
-    (buildPackages.python3.withPackages (
+    (python3.withPackages (
       ps: with ps; [
         attrs
         jinja2
