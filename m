From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixosTests.sing-box: migrate config
Date: Mon, 04 Aug 2025 06:07:05 +0000
Message-ID: <430835.patch.664e9fc074f8@nixpkgs.nixlore.dev>
In-Reply-To: <430835@nixpkgs.nixlore.dev>
References: <430835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430835/commits/664e9fc074f89566725af1cc137e9d01f74d56b1
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/sing-box.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/nixos/tests/sing-box.nix b/nixos/tests/sing-box.nix
index 33720d08f673..26ac949f270d 100644
--- a/nixos/tests/sing-box.nix
+++ b/nixos/tests/sing-box.nix
@@ -439,26 +439,19 @@ in
             dns = {
               final = "dns:default";
               independent_cache = true;
-              fakeip = {
-                enabled = true;
-                inet4_range = "198.18.0.0/16";
-              };
               servers = [
                 {
-                  detour = "outbound:direct";
+                  type = "udp";
                   tag = "dns:default";
-                  address = hosts."${target_host}";
+                  server = hosts."${target_host}";
                 }
                 {
+                  type = "fakeip";
                   tag = "dns:fakeip";
-                  address = "fakeip";
+                  inet4_range = "198.18.0.0/16";
                 }
               ];
               rules = [
-                {
-                  outbound = [ "any" ];
-                  server = "dns:default";
-                }
                 {
                   query_type = [
                     "A"
@@ -482,6 +475,7 @@ in
               }
             ];
             route = {
+              default_domain_resolver = "dns:default";
               default_interface = "eth1";
               final = "outbound:direct";
               rules = [
