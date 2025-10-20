From: "Philipp Riegger" <philipp@riegger.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.atticd: add test with postgres
Date: Mon, 20 Oct 2025 18:55:58 +0000
Message-ID: <453952.patch.aff1cd6c2805@nixpkgs.nixlore.dev>
In-Reply-To: <453952@nixpkgs.nixlore.dev>
References: <453952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453952/commits/aff1cd6c2805739dc73572f1e804bd2e6adf2a09
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/atticd.nix | 53 ++++++++++++++++++++++++++++++++++--------
 1 file changed, 43 insertions(+), 10 deletions(-)

diff --git a/nixos/tests/atticd.nix b/nixos/tests/atticd.nix
index dd0790fe65e7..58acbd430f10 100644
--- a/nixos/tests/atticd.nix
+++ b/nixos/tests/atticd.nix
@@ -29,6 +29,35 @@ in
       ];
     };
 
+    localWithPostgres = {
+      services.atticd = {
+        enable = true;
+        settings = {
+          database = {
+            url = "postgres:///atticd?host=/run/postgresql";
+          };
+        };
+
+        inherit environmentFile;
+      };
+
+      services.postgresql = {
+        enable = true;
+
+        ensureDatabases = [ "atticd" ];
+        ensureUsers = [
+          {
+            name = "atticd";
+            ensureDBOwnership = true;
+          }
+        ];
+      };
+
+      environment.systemPackages = [
+        pkgs.attic-client
+      ];
+    };
+
     s3 = {
       services.atticd = {
         enable = true;
@@ -65,16 +94,23 @@ in
     ''
       start_all()
 
+      def check_push(node) -> None:
+          node.wait_for_unit("atticd.service")
+          token = node.succeed("atticd-atticadm make-token --sub stop --validity 1y --create-cache '*' --pull '*' --push '*' --delete '*' --configure-cache '*' --configure-cache-retention '*'").strip()
+
+          node.succeed(f"attic login local http://localhost:8080 {token}")
+          node.succeed("attic cache create test-cache")
+          node.succeed("attic push test-cache ${environmentFile}")
+
       with subtest("local storage push"):
-          local.wait_for_unit("atticd.service")
-          token = local.succeed("atticd-atticadm make-token --sub stop --validity 1y --create-cache '*' --pull '*' --push '*' --delete '*' --configure-cache '*' --configure-cache-retention '*'").strip()
+          check_push(local)
+
+      with subtest("local storage with postgres db push"):
+          localWithPostgres.wait_for_unit("postgresql.target")
 
-          local.succeed(f"attic login local http://localhost:8080 {token}")
-          local.succeed("attic cache create test-cache")
-          local.succeed("attic push test-cache ${environmentFile}")
+          check_push(localWithPostgres)
 
       with subtest("s3 storage push"):
-          s3.wait_for_unit("atticd.service")
           s3.wait_for_unit("minio.service")
           s3.wait_for_open_port(9000)
           s3.succeed(
@@ -83,10 +119,7 @@ in
               + "${accessKey} ${secretKey} --api s3v4",
               "mc mb minio/attic",
           )
-          token = s3.succeed("atticd-atticadm make-token --sub stop --validity 1y --create-cache '*' --pull '*' --push '*' --delete '*' --configure-cache '*' --configure-cache-retention '*'").strip()
 
-          s3.succeed(f"attic login s3 http://localhost:8080 {token}")
-          s3.succeed("attic cache create test-cache")
-          s3.succeed("attic push test-cache ${environmentFile}")
+          check_push(s3)
     '';
 }
