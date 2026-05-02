From: "Francesco Pompo" <deade1e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] use lib.mkIf for nftables declaration
Date: Sat, 02 May 2026 15:54:48 +0000
Message-ID: <515902.patch.933f34fc5b78@nixpkgs.nixlore.dev>
In-Reply-To: <515902@nixpkgs.nixlore.dev>
References: <515902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515902/commits/933f34fc5b784f1835314294a77057ca48c1bc07
X-GitHub-Login: deade1e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/tor.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/tor.nix b/nixos/modules/services/networking/tor.nix
index f2536c46c342..42d804a07a86 100644
--- a/nixos/modules/services/networking/tor.nix
+++ b/nixos/modules/services/networking/tor.nix
@@ -196,8 +196,8 @@ in
     # regarding IPv6 traffic, so it gets simply dropped at the end of filter
     # chains. That's on purpose as IPv6 has not been tested.
     networking.nftables.tables = {
-      tor = {
-        enable = config.networking.tor.client.enable;
+      tor = lib.mkIf config.networking.tor.client.enable {
+        enable = true;
         family = "inet";
         content = ''
 
@@ -262,8 +262,8 @@ in
         '';
       };
 
-      tor-router = {
-        enable = config.networking.tor.router.enable;
+      tor-router = lib.mkIf config.networking.tor.router.enable {
+        enable = true;
         family = "inet";
         content = ''
 
