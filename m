From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] nixos/tests: nix.enable where needed
Date: Mon, 04 May 2026 21:31:40 +0000
Message-ID: <516645.patch.76548361d2a5@nixpkgs.nixlore.dev>
In-Reply-To: <516645@nixpkgs.nixlore.dev>
References: <516645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516645/commits/76548361d2a5f205991568b1ac5f69b6f505ff6a
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/activation/nix-channel.nix | 4 ++++
 nixos/tests/atticd.nix                 | 4 ++++
 nixos/tests/binary-cache.nix           | 3 +++
 3 files changed, 11 insertions(+)

diff --git a/nixos/tests/activation/nix-channel.nix b/nixos/tests/activation/nix-channel.nix
index 4452a89bdb74..77275c94e469 100644
--- a/nixos/tests/activation/nix-channel.nix
+++ b/nixos/tests/activation/nix-channel.nix
@@ -7,6 +7,10 @@
   meta.maintainers = with lib.maintainers; [ nikstur ];
 
   nodes.machine = {
+    # - nix.enable gates nix.channel.enable behaviors
+    # - disabled by default. See all-tests.nix / tag(no-nix-by-default)
+    nix.enable = true;
+
     nix.channel.enable = true;
   };
 
diff --git a/nixos/tests/atticd.nix b/nixos/tests/atticd.nix
index 5768da1def7a..ac4b7a737512 100644
--- a/nixos/tests/atticd.nix
+++ b/nixos/tests/atticd.nix
@@ -15,6 +15,8 @@ in
 
   nodes = {
     local = {
+      nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
+
       services.atticd = {
         enable = true;
 
@@ -27,6 +29,8 @@ in
     };
 
     s3 = {
+      nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
+
       services.atticd = {
         enable = true;
         settings = {
diff --git a/nixos/tests/binary-cache.nix b/nixos/tests/binary-cache.nix
index c74595bd90f0..6d80f904aebd 100644
--- a/nixos/tests/binary-cache.nix
+++ b/nixos/tests/binary-cache.nix
@@ -7,6 +7,9 @@
     { pkgs, ... }:
     {
       imports = [ ../modules/installer/cd-dvd/channel.nix ];
+
+      nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
+
       environment.systemPackages = with pkgs; [
         openssl
         python3
