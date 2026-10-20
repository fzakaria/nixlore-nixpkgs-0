From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-snowflake-exporter: latest-unstable-2026-10-07 -> 0-unstable-2026-10-07, add version-regex
Date: Tue, 20 Oct 2026 03:11:17 +0000
Message-ID: <576210.patch.bc228e5ec631@nixpkgs.nixlore.dev>
In-Reply-To: <576210@nixpkgs.nixlore.dev>
References: <576210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576210/commits/bc228e5ec631cb3a40bb168823f239d1a1cfb402
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-snowflake-exporter/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-snowflake-exporter/package.nix b/pkgs/by-name/pr/prometheus-snowflake-exporter/package.nix
index de9045d2812e..45d90f5f22fc 100644
--- a/pkgs/by-name/pr/prometheus-snowflake-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-snowflake-exporter/package.nix
@@ -10,7 +10,7 @@ buildGoModule (finalAttrs: {
   pname = "prometheus-snowflake-exporter";
   # No tagged release upstream (only a moving `latest` tag), so pin the commit and
   # use nixpkgs' unstable versioning. Bump the date + rev on update.
-  version = "latest-unstable-2026-10-07";
+  version = "0-unstable-2026-10-07";
 
   __structuredAttrs = true;
 
@@ -35,7 +35,10 @@ buildGoModule (finalAttrs: {
   doInstallCheck = true;
 
   passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version=branch" ];
+    extraArgs = [
+      "--version=branch"
+      "--version-regex=(\\d.*)"
+    ];
   };
 
   meta = {
