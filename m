From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/immich: test thumbnail generation from PEF format
Date: Sat, 11 Oct 2025 16:28:57 +0000
Message-ID: <451048.patch.a6c712b2619f@nixpkgs.nixlore.dev>
In-Reply-To: <451048@nixpkgs.nixlore.dev>
References: <451048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451048/commits/a6c712b2619f46881462a63b4e5cf2ca04b01d56
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This previously failed: https://github.com/NixOS/nixpkgs/issues/450972
---
 nixos/tests/web-apps/immich.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/nixos/tests/web-apps/immich.nix b/nixos/tests/web-apps/immich.nix
index e9b3c38961fd..fddc681620f1 100644
--- a/nixos/tests/web-apps/immich.nix
+++ b/nixos/tests/web-apps/immich.nix
@@ -27,6 +27,12 @@
           notifications.smtp.transport.password = "/etc/shadow";
         };
       };
+
+      # licensed under  CC0 1.0: https://github.com/NixOS/nixpkgs/issues/450972#issuecomment-3393545531
+      environment.etc.photos.source = pkgs.fetchzip {
+        url = "https://github.com/user-attachments/files/22865871/IMGP5923.zip";
+        hash = "sha256-ux0IG1qCB1s8GKsZp9R0rvwEZxeXm5FnuS9kYstKVmo=";
+      };
     };
 
   testScript = ''
@@ -57,6 +63,13 @@
     res = machine.succeed("immich server-info")
     print(res)
 
+    with subtest("Test thumbnail generation from PEF format"):
+      res = machine.succeed("immich upload --json-output /etc/photos/IMGP5923.PEF | tail -n +4")
+      asset_id = json.loads(res)["newAssets"][0]["id"]
+      machine.wait_until_succeeds(f"""
+        curl -fI -X GET -H 'Cookie: immich_access_token={token}' http://localhost:2283/api/assets/{asset_id}/thumbnail
+      """)
+
     machine.succeed("""
       curl -f -X PUT -H 'Cookie: immich_access_token=%s' --json '{ "command": "start" }' http://localhost:2283/api/jobs/backupDatabase
     """ % token)
