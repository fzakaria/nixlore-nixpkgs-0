From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vesktop: fix use_system_vencord.patch
Date: Sun, 09 Nov 2025 23:59:34 +0000
Message-ID: <460198.patch.bea143ee5d21@nixpkgs.nixlore.dev>
In-Reply-To: <460198@nixpkgs.nixlore.dev>
References: <460198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460198/commits/bea143ee5d21482ea76d3791310c8e23d311508f
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fcc20fbb35d60546496f93f6b836bca334b8af31)
---
 .../ve/vesktop/use_system_vencord.patch       | 21 ++++++++-----------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ve/vesktop/use_system_vencord.patch b/pkgs/by-name/ve/vesktop/use_system_vencord.patch
index 99ac643ef653..a9df59da9268 100644
--- a/pkgs/by-name/ve/vesktop/use_system_vencord.patch
+++ b/pkgs/by-name/ve/vesktop/use_system_vencord.patch
@@ -1,13 +1,10 @@
-diff --git a/src/main/constants.ts b/src/main/constants.ts
-index 40d91a5..7b46bbf 100644
---- a/src/main/constants.ts
-+++ b/src/main/constants.ts
-@@ -49,7 +49,7 @@ export const VENCORD_THEMES_DIR = join(DATA_DIR, "themes");
- // as otherwise "DATA_DIR" (which is used by ./settings) will be uninitialised
- export const VENCORD_FILES_DIR =
-     (require("./settings") as typeof import("./settings")).State.store.vencordDir ||
--    join(SESSION_DATA_DIR, "vencordFiles");
-+    "@vencord@";
- 
- export const USER_AGENT = `Vesktop/${app.getVersion()} (https://github.com/Vencord/Vesktop)`;
+diff --git a/src/main/vencordFilesDir.ts b/src/main/vencordFilesDir.ts
+index 8ef9ab8..ac376e0 100644
+--- a/src/main/vencordFilesDir.ts
++++ b/src/main/vencordFilesDir.ts
+@@ -10,4 +10,4 @@ import { SESSION_DATA_DIR } from "./constants";
+ import { State } from "./settings";
  
+ // this is in a separate file to avoid circular dependencies
+-export const VENCORD_FILES_DIR = State.store.vencordDir || join(SESSION_DATA_DIR, "vencordFiles");
++export const VENCORD_FILES_DIR = State.store.vencordDir || "@vencord@";
