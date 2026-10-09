From: "kurogeek" <kurogeek@lmvhaus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.inventree: increase virtualisation.memorySize to 2048
Date: Fri, 09 Oct 2026 04:37:36 +0000
Message-ID: <571982.patch.2bb8785afd4b@nixpkgs.nixlore.dev>
In-Reply-To: <571982@nixpkgs.nixlore.dev>
References: <571982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571982/commits/2bb8785afd4bb4e3572c84019f7b319d8da1e3bb
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a43af5ebdc29932db282f05c54f61606ca0aa0a0)
---
 nixos/tests/inventree.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/inventree.nix b/nixos/tests/inventree.nix
index 34fe8730ae67..07a0f371985b 100644
--- a/nixos/tests/inventree.nix
+++ b/nixos/tests/inventree.nix
@@ -7,11 +7,14 @@
 
   nodes = {
     psqlTest = {
+      # qcluster workers + gunicorn + postgres exceed the 1 GiB default
+      virtualisation.memorySize = 2048;
       services.inventree = {
         enable = true;
       };
     };
     mysqlTest = {
+      virtualisation.memorySize = 2048;
       services.inventree = {
         enable = true;
         database.dbtype = "mysql";
