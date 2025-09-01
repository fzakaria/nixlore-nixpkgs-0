From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/mattermost: remove fallback charset for MySQL
Date: Mon, 01 Sep 2025 02:19:42 +0000
Message-ID: <439044.patch.e15890c3fee2@nixpkgs.nixlore.dev>
In-Reply-To: <439044@nixpkgs.nixlore.dev>
References: <439044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439044/commits/e15890c3fee2fda9387041334d1041d236846db5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was causing issues on newer versions of MariaDB (breaking
NixOS tests) like:

```
Error 1064 (42000): You have an error in your SQL syntax;
check the manual that corresponds to your MariaDB server version
for the right syntax to use near '%2Cutf8' at line 1
```

Since this is simply a fallback character set and all supported versions
of MariaDB support utf8mb4, delete the fallback.

This change should be fully compatible with existing deployments.

(cherry picked from commit 6cc8a8cdb582660c8f33f23ad949f4a5da07ee7a)
---
 nixos/modules/services/web-apps/mattermost.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
index 83c9181ff302..f3d3be43eabc 100644
--- a/nixos/modules/services/web-apps/mattermost.nix
+++ b/nixos/modules/services/web-apps/mattermost.nix
@@ -668,7 +668,7 @@ in
               }
             else if cfg.database.driver == "mysql" then
               {
-                charset = "utf8mb4,utf8";
+                charset = "utf8mb4";
                 writeTimeout = "60s";
                 readTimeout = "60s";
               }
@@ -682,7 +682,7 @@ in
               }
             else if config.mattermost.database.driver == "mysql" then
               {
-                charset = "utf8mb4,utf8";
+                charset = "utf8mb4";
                 writeTimeout = "60s";
                 readTimeout = "60s";
               }
