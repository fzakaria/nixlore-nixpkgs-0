From: "Sophie D" <commits@scd31.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: use multi_v7_defconfig on armv7
Date: Mon, 05 Oct 2026 12:23:50 +0000
Message-ID: <570494.patch.91bcb0dd7e04@nixpkgs.nixlore.dev>
In-Reply-To: <570494@nixpkgs.nixlore.dev>
References: <570494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570494/commits/91bcb0dd7e043bd75167e7c7e386a3118108de34
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/generic.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 284f3f1e1820..7b2fee01bfab 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -34,7 +34,9 @@ lib.makeOverridable (
     # Allows overriding the default defconfig
     # TODO: Reconsider some of these defaults?
     defconfig ?
-      if stdenv.hostPlatform.isAarch32 && stdenv.hostPlatform.parsed.cpu.version or null == "5" then
+      if stdenv.hostPlatform.isArmv7 then
+        "multi_v7_defconfig"
+      else if stdenv.hostPlatform.isAarch32 && stdenv.hostPlatform.parsed.cpu.version or null == "5" then
         "multi_v5_defconfig"
       else if stdenv.hostPlatform.isAarch32 && stdenv.hostPlatform.parsed.cpu.version or null == "6" then
         "bcm2835_defconfig"
