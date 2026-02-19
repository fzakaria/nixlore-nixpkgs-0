From: "Issam E. Maghni" <issam.e.maghni@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/nfs: use nfs4 fs type
Date: Thu, 19 Feb 2026 13:51:17 +0000
Message-ID: <492102.patch.7cf07e95518e@nixpkgs.nixlore.dev>
In-Reply-To: <492102@nixpkgs.nixlore.dev>
References: <492102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492102/commits/7cf07e95518e824d1ee9495aff272da847bdb9b3
X-GitHub-Login: concatime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nfs/kerberos.nix | 3 +--
 nixos/tests/nfs/simple.nix   | 7 ++++---
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/nfs/kerberos.nix b/nixos/tests/nfs/kerberos.nix
index f9720cfb87e2..feb95e8bf2a5 100644
--- a/nixos/tests/nfs/kerberos.nix
+++ b/nixos/tests/nfs/kerberos.nix
@@ -45,9 +45,8 @@ import ../make-test-python.nix (
           virtualisation.fileSystems = {
             "/data" = {
               device = "server.nfs.test:/";
-              fsType = "nfs";
+              fsType = "nfs4";
               options = [
-                "nfsvers=4"
                 "sec=krb5p"
                 "noauto"
               ];
diff --git a/nixos/tests/nfs/simple.nix b/nixos/tests/nfs/simple.nix
index 3f2b8d3bbb1c..caa20948e729 100644
--- a/nixos/tests/nfs/simple.nix
+++ b/nixos/tests/nfs/simple.nix
@@ -1,5 +1,6 @@
 import ../make-test-python.nix (
   {
+    lib,
     pkgs,
     version ? 4,
     ...
@@ -13,9 +14,9 @@ import ../make-test-python.nix (
         virtualisation.fileSystems = {
           "/data" = {
             # nfs4 exports the export with fsid=0 as a virtual root directory
-            device = if (version == 4) then "server:/" else "server:/data";
-            fsType = "nfs";
-            options = [ "vers=${toString version}" ];
+            device = if version == 4 then "server:/" else "server:/data";
+            fsType = if version == 4 then "nfs4" else "nfs";
+            options = lib.mkIf (version != 4) [ "vers=${toString version}" ];
           };
         };
         networking.firewall.enable = false; # FIXME: only open statd
