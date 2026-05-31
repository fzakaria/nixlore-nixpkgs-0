From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moodle: update documentRoot path to /public
Date: Sun, 31 May 2026 15:26:12 +0000
Message-ID: <526393.patch.f918693e37c3@nixpkgs.nixlore.dev>
In-Reply-To: <526393@nixpkgs.nixlore.dev>
References: <526393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526393/commits/f918693e37c32e943f919b98c97adad4df6a09d0
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/moodle.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/moodle.nix b/nixos/modules/services/web-apps/moodle.nix
index 4967587aa5b4..4a3bbb978d41 100644
--- a/nixos/modules/services/web-apps/moodle.nix
+++ b/nixos/modules/services/web-apps/moodle.nix
@@ -326,9 +326,9 @@ in
       virtualHosts.${cfg.virtualHost.hostName} = mkMerge [
         cfg.virtualHost
         {
-          documentRoot = mkForce "${cfg.package}/share/moodle";
+          documentRoot = mkForce "${cfg.package}/share/moodle/public";
           extraConfig = ''
-            <Directory "${cfg.package}/share/moodle">
+            <Directory "${cfg.package}/share/moodle/public">
               <FilesMatch "\.php$">
                 <If "-f %{REQUEST_FILENAME}">
                   SetHandler "proxy:unix:${fpm.socket}|fcgi://localhost/"
