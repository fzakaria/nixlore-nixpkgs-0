From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/immich: add immich-admin wrapper
Date: Tue, 03 Mar 2026 21:53:07 +0000
Message-ID: <451949.r3885253026@nixpkgs.nixlore.dev>
In-Reply-To: <451949@nixpkgs.nixlore.dev>
References: <451949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451949#pullrequestreview-3885253026
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you add the following test case to the NixOS test?

```patch
diff --git a/nixos/tests/web-apps/immich.nix b/nixos/tests/web-apps/immich.nix
index 406b51600c4e..979d03f56d4a 100644
--- a/nixos/tests/web-apps/immich.nix
+++ b/nixos/tests/web-apps/immich.nix
@@ -78,5 +78,12 @@
     """ % token)
     assert sum(json.loads(res)["backupDatabase"]["jobCounts"].values()) >= 1
     machine.wait_until_succeeds("ls /var/lib/immich/backups/*.sql.gz")
+
+    with subtest("Test immich-admin"):
+      machine.succeed("echo admin2 | immich-admin reset-admin-password")
+      machine.succeed("""
+        curl -f --json '{ "email": "test@example.com", "password": "admin2" }' http://localhost:2283/api/auth/login
+      """)
+
   '';
 }

```
