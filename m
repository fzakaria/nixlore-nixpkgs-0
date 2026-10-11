From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: gate nss-resolve on withResolved
Date: Sun, 11 Oct 2026 19:20:55 +0000
Message-ID: <572926.patch.b14746170084@nixpkgs.nixlore.dev>
In-Reply-To: <572926@nixpkgs.nixlore.dev>
References: <572926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572926/commits/b147461700846618c7f2e5348c41c7aab39949f7
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 958c424ba30e..ba1bddf697ee 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -477,7 +477,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # NSS
     (lib.mesonEnable "nss-mymachines" (withNss && withMachined))
-    (lib.mesonEnable "nss-resolve" withNss)
+    (lib.mesonEnable "nss-resolve" (withNss && withResolved))
     (lib.mesonBool "nss-myhostname" withNss)
     (lib.mesonBool "nss-systemd" withNss)
 
