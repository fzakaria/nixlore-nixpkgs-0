From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] libnvme: specify and set meta.pkgConfigModules
Date: Sun, 27 Sep 2026 20:41:01 +0000
Message-ID: <567637.patch.df3e045d9bb1@nixpkgs.nixlore.dev>
In-Reply-To: <567637@nixpkgs.nixlore.dev>
References: <567637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567637/commits/df3e045d9bb1c595a809c5f70c676a0f15e36726
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnvme/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/li/libnvme/package.nix b/pkgs/by-name/li/libnvme/package.nix
index 9f261c34de57..55f0eb07546b 100644
--- a/pkgs/by-name/li/libnvme/package.nix
+++ b/pkgs/by-name/li/libnvme/package.nix
@@ -1,5 +1,6 @@
 {
   fetchFromGitHub,
+  testers,
   bash,
   json_c,
   keyutils,
@@ -66,11 +67,19 @@ stdenv.mkDerivation (finalAttrs: {
   # mocked ioctl conflicts with the musl one: https://github.com/NixOS/nixpkgs/pull/263768#issuecomment-1782877974
   doCheck = !stdenv.hostPlatform.isMusl;
 
+  passthru.tests = {
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  };
+
   meta = {
     description = "C Library for NVM Express on Linux";
     homepage = "https://github.com/linux-nvme/libnvme";
     maintainers = with lib.maintainers; [ vifino ];
     license = with lib.licenses; [ lgpl21Plus ];
     platforms = lib.platforms.linux;
+    pkgConfigModules = [
+      "libnvme"
+      "libnvme-mi"
+    ];
   };
 })
