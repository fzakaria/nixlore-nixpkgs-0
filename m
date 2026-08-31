From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/forgejo-runner: fix typo in migration instructions
Date: Mon, 31 Aug 2026 13:23:01 +0000
Message-ID: <558390.patch.d8c09000c393@nixpkgs.nixlore.dev>
In-Reply-To: <558390@nixpkgs.nixlore.dev>
References: <558390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558390/commits/d8c09000c393a017df77640af5bb99dcffb03fef
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hard-coded value "native" is a leftover from my testing, as one of
my instances has a runner called "native".
---
 .../services/continuous-integration/forgejo-runner.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/forgejo-runner.nix b/nixos/modules/services/continuous-integration/forgejo-runner.nix
index e8d65cd2ccbc..271f7be14c88 100644
--- a/nixos/modules/services/continuous-integration/forgejo-runner.nix
+++ b/nixos/modules/services/continuous-integration/forgejo-runner.nix
@@ -89,7 +89,7 @@ in
                     to extract two values from it. Given the instance name of "${name}", you should
                     be able to find it at `/var/lib/gitea-runner/${name}/.runner'.
 
-                 2. Read the contents of it, for example using `cat /var/lib/gitea-runner/native/.runner'.
+                 2. Read the contents of it, for example using `cat /var/lib/gitea-runner/${name}/.runner'.
 
                  3. Take note of the "uuid" and set the option `${options.settings}.server.connections.default.uuid'
                     to that value. For example "c9e50be9-a7c3-4aee-ba35-624c4ff8c519".
@@ -110,7 +110,7 @@ in
                     to extract two values from it. Given the instance name of "${name}", you should
                     be able to find it at `/var/lib/gitea-runner/${name}/.runner'.
 
-                 2. Read the contents of it, for example using `cat /var/lib/gitea-runner/native/.runner'.
+                 2. Read the contents of it, for example using `cat /var/lib/gitea-runner/${name}/.runner'.
 
                  3. Take note of the "uuid" and set the option `${options.settings}.server.connections.default.uuid'
                     to that value. For example "c9e50be9-a7c3-4aee-ba35-624c4ff8c519".
