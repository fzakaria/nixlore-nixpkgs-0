From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/kexec: add maintainer
Date: Sun, 27 Sep 2026 01:52:49 +0000
Message-ID: <567312.patch.c3a2a89dc2a1@nixpkgs.nixlore.dev>
In-Reply-To: <567312@nixpkgs.nixlore.dev>
References: <567312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567312/commits/c3a2a89dc2a10f96af8ddc05d41137d0343c3de4
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/kexec.nix | 4 ++++
 nixos/tests/kexec.nix               | 2 +-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/kexec.nix b/nixos/modules/system/boot/kexec.nix
index d5272ff4da95..89a8f752678c 100644
--- a/nixos/modules/system/boot/kexec.nix
+++ b/nixos/modules/system/boot/kexec.nix
@@ -9,6 +9,10 @@ let
   cfg = config.boot.kexec;
 in
 {
+  meta = {
+    inherit (pkgs.kexec-tools.meta) maintainers;
+  };
+
   options.boot.kexec = {
     enable = lib.mkEnableOption "kexec" // {
       default = lib.meta.availableOn pkgs.stdenv.hostPlatform pkgs.kexec-tools;
diff --git a/nixos/tests/kexec.nix b/nixos/tests/kexec.nix
index 0e40796a86c0..84af2ead82eb 100644
--- a/nixos/tests/kexec.nix
+++ b/nixos/tests/kexec.nix
@@ -2,7 +2,7 @@
 {
   name = "kexec";
   meta = with lib.maintainers; {
-    maintainers = [
+    maintainers = pkgs.kexec-tools.meta.maintainers ++ [
       flokli
       lassulus
     ];
