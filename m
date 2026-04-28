From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] nixosTests.prefect: fix
Date: Tue, 28 Apr 2026 03:59:12 +0000
Message-ID: <514306.patch.b323966ae803@nixpkgs.nixlore.dev>
In-Reply-To: <514306@nixpkgs.nixlore.dev>
References: <514306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514306/commits/b323966ae803c7c4f497684cc5e5721acf42d836
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/prefect.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/prefect.nix b/nixos/tests/prefect.nix
index 0e2f1a36c687..c54a69f89e43 100644
--- a/nixos/tests/prefect.nix
+++ b/nixos/tests/prefect.nix
@@ -11,6 +11,7 @@ in
       {
         services.prefect = {
           enable = true;
+          baseUrl = "http://127.0.0.1";
         };
       };
   };
@@ -18,7 +19,7 @@ in
   testScript = ''
     machine.start()
     machine.wait_for_unit("prefect-server.service")
-    machine.wait_for_open_port("${mainPort}")
+    machine.wait_for_open_port(${mainPort})
   '';
 
   meta = with lib.maintainers; {
