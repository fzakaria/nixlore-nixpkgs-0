From: "Anthony Wang" <a@unnamed.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lemmy: update documentation
Date: Tue, 16 Jun 2026 02:54:13 +0000
Message-ID: <532167.patch.42b3aa135718@nixpkgs.nixlore.dev>
In-Reply-To: <532167@nixpkgs.nixlore.dev>
References: <532167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532167/commits/42b3aa135718e754c00d66456dc68903927cffb8
X-GitHub-Login: i-love-lean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

settings.database.createLocally was changed to just database.createLocally and there's now an option to enable nginx for Lemmy
---
 nixos/modules/services/web-apps/lemmy.md | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/web-apps/lemmy.md b/nixos/modules/services/web-apps/lemmy.md
index a3924448ceb5..02696d4601f1 100644
--- a/nixos/modules/services/web-apps/lemmy.md
+++ b/nixos/modules/services/web-apps/lemmy.md
@@ -1,26 +1,24 @@
 # Lemmy {#module-services-lemmy}
 
-Lemmy is a federated alternative to reddit in rust.
+Lemmy is a federated alternative to Reddit in Rust.
 
 ## Quickstart {#module-services-lemmy-quickstart}
 
-The minimum to start lemmy is
+The minimum to start Lemmy is
 
 ```nix
 {
   services.lemmy = {
     enable = true;
-    settings = {
-      hostname = "lemmy.union.rocks";
-      database.createLocally = true;
-    };
+    settings.hostname = "lemmy.union.rocks";
+    database.createLocally = true;
     caddy.enable = true;
   };
 }
 ```
 
 This will start the backend on port 8536 and the frontend on port 1234.
-It will expose your instance with a caddy reverse proxy to the hostname you've provided.
+It will expose your instance with a Caddy reverse proxy to the hostname you've provided.
 Postgres will be initialized on that same instance automatically.
 
 ## Usage {#module-services-lemmy-usage}
@@ -29,5 +27,4 @@ On first connection you will be asked to define an admin user.
 
 ## Missing {#module-services-lemmy-missing}
 
-- Exposing with nginx is not implemented yet.
-- This has been tested using a local database with a unix socket connection. Using different database settings will likely require modifications
+- This has been tested using a local database with a Unix socket connection. Using different database settings will likely require modifications.
