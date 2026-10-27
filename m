From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/dawarich: sync sidekiq job classes
Date: Tue, 27 Oct 2026 10:48:44 +0000
Message-ID: <579621.patch.9469cd9ed11b@nixpkgs.nixlore.dev>
In-Reply-To: <579621@nixpkgs.nixlore.dev>
References: <579621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579621/commits/9469cd9ed11bfd3fce875f7843f9519716dfac6a
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/web-apps/dawarich.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/dawarich.nix b/nixos/modules/services/web-apps/dawarich.nix
index a8f7af78a072..394d41607c9e 100644
--- a/nixos/modules/services/web-apps/dawarich.nix
+++ b/nixos/modules/services/web-apps/dawarich.nix
@@ -294,8 +294,9 @@ in
           attrsOf (submodule {
             options = {
               jobClasses = lib.mkOption {
-                # https://github.com/Freika/dawarich/blob/0.37.2/config/sidekiq.yml
+                # https://github.com/Freika/dawarich/blob/1.18.1/config/sidekiq.yml
                 type = listOf (enum [
+                  "achievements"
                   "app_version_checking"
                   "archival"
                   "cache"
@@ -303,6 +304,7 @@ in
                   "default"
                   "digests"
                   "exports"
+                  "extractions"
                   "families"
                   "highest_priority"
                   "imports"
@@ -312,10 +314,12 @@ in
                   "points"
                   "posters"
                   "reverse_geocoding"
+                  "route_videos"
                   "stats"
                   "tracks"
                   "trips"
                   "visit_suggesting"
+                  "webhooks"
                 ]);
                 description = ''
                   If not empty, which job classes should be executed by this process.
