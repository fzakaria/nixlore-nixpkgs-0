From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] libnvme: add packages to passthru.tests
Date: Sun, 27 Sep 2026 20:41:05 +0000
Message-ID: <567637.patch.1fe5c3672d88@nixpkgs.nixlore.dev>
In-Reply-To: <567637@nixpkgs.nixlore.dev>
References: <567637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567637/commits/1fe5c3672d8813e8177d60746b0281db09986911
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnvme/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/libnvme/package.nix b/pkgs/by-name/li/libnvme/package.nix
index 43c3659c146b..5a54c11b87fb 100644
--- a/pkgs/by-name/li/libnvme/package.nix
+++ b/pkgs/by-name/li/libnvme/package.nix
@@ -16,6 +16,11 @@
   systemd,
   # ImportError: cannot import name 'mlog' from 'mesonbuild'
   withDocs ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
+
+  # for passthru.tests
+  networkmanager,
+  nvme-cli,
+  libblockdev,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -78,6 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests = {
     pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    inherit networkmanager nvme-cli libblockdev;
   };
 
   meta = {
