From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liburcu: 0.15.4 -> 0.15.5
Date: Tue, 11 Nov 2025 20:39:08 +0000
Message-ID: <460763.patch.ea793d8374b3@nixpkgs.nixlore.dev>
In-Reply-To: <460763@nixpkgs.nixlore.dev>
References: <460763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460763/commits/ea793d8374b3449fd95dc80b6c7dc19ef147537a
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://raw.githubusercontent.com/urcu/userspace-rcu/v0.15.5/ChangeLog
---
 pkgs/by-name/li/liburcu/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/liburcu/package.nix b/pkgs/by-name/li/liburcu/package.nix
index 7a1538aa9def..e7dae0dec76d 100644
--- a/pkgs/by-name/li/liburcu/package.nix
+++ b/pkgs/by-name/li/liburcu/package.nix
@@ -3,15 +3,16 @@
   stdenv,
   fetchurl,
   perl,
+  gitUpdater,
 }:
 
 stdenv.mkDerivation rec {
-  version = "0.15.4";
+  version = "0.15.5";
   pname = "liburcu";
 
   src = fetchurl {
     url = "https://lttng.org/files/urcu/userspace-rcu-${version}.tar.bz2";
-    hash = "sha256-EaFKdmCsm6nAu9Oy2BcYUj0n3GyKnfq9XkAbQGZz7jo=";
+    hash = "sha256-sveHqKg1EsMlmecc2rzFExRklHuCAUiWvRFBOy14LeE=";
   };
 
   outputs = [
@@ -27,6 +28,11 @@ stdenv.mkDerivation rec {
   preCheck = "patchShebangs tests/unit";
   doCheck = true;
 
+  passthru.updateScript = gitUpdater {
+    url = "https://git.lttng.org/userspace-rcu.git";
+    rev-prefix = "v";
+  };
+
   meta = {
     description = "Userspace RCU (read-copy-update) library";
     homepage = "https://lttng.org/urcu";
