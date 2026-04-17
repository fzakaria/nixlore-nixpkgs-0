From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] strichliste: init at 2.0.0
Date: Fri, 17 Apr 2026 00:05:24 +0000
Message-ID: <510427.c4264257239@nixpkgs.nixlore.dev>
In-Reply-To: <510427@nixpkgs.nixlore.dev>
References: <510427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510427#issuecomment-4264257239
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed postgresql from the test, since undoing transaction results in an SQL error.

https://github.com/strichliste/strichliste-backend/issues/81

```patch
diff --git a/nixos/tests/web-apps/strichliste.nix b/nixos/tests/web-apps/strichliste.nix
index 5e7f6698343b..9d64c113f0c2 100644
--- a/nixos/tests/web-apps/strichliste.nix
+++ b/nixos/tests/web-apps/strichliste.nix
@@ -37,26 +37,6 @@
             };
           };
         };
-
-        specialisation.pgsql = {
-          inheritParentConfig = true;
-          configuration = {
-            services.postgresql = {
-              enable = true;
-              ensureUsers = [
-                {
-                  name = "strichliste";
-                  ensureDBOwnership = true;
-                }
-              ];
-              ensureDatabases = [ "strichliste" ];
-            };
-
-            services.strichliste.environment = {
-              DATABASE_URL = "postgresql://strichliste@localhost/strichliste?host=/run/postgresql";
-            };
-          };
-        };
       };
   };
 
@@ -121,12 +101,5 @@
 
       # sqlite
       test()
-
-      # Allow database creation
-      server.execute("rm /var/lib/strichliste/.db-init")
-      server.succeed("${nodes.server.system.build.toplevel}/specialisation/pgsql/bin/switch-to-configuration test")
-
-      # postgres
-      test()
     '';
 }
```
