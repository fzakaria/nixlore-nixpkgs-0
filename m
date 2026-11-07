From: =?utf-8?q?Rasmus_Pr=C3=A9centh?= <rasmus@precenth.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/castsponsorskip: fix config generation
Date: Sat, 07 Nov 2026 21:04:42 +0000
Message-ID: <584689.patch.e7f4b3a811a9@nixpkgs.nixlore.dev>
In-Reply-To: <584689@nixpkgs.nixlore.dev>
References: <584689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584689/commits/e7f4b3a811a9d9d74c7c5eb709e9159facc11ec4
X-GitHub-Login: Prillan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/castsponsorskip.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/castsponsorskip.nix b/nixos/modules/services/misc/castsponsorskip.nix
index 0b7eb39de9c8..89867b073f71 100644
--- a/nixos/modules/services/misc/castsponsorskip.nix
+++ b/nixos/modules/services/misc/castsponsorskip.nix
@@ -16,7 +16,7 @@ in
         type = (pkgs.formats.yaml { }).type;
         default = { };
         example = {
-          CSS_SKIP_SPONSORS = false;
+          skip-sponsors = false;
         };
         description = "Configuration for the service. List of options all options <https://github.com/gabe565/CastSponsorSkip/blob/main/docs/envs.md>.";
       };
@@ -28,7 +28,7 @@ in
         # Needed, even if empty, to avoid searching for a file in
         # the user home directory, which doesn't exist for
         # dynamic users
-        config = (pkgs.formats.yaml cfg.config).generate "config.yaml" { };
+        config = (pkgs.formats.yaml { }).generate "config.yaml" cfg.config;
       in
       {
         description = "Skip YouTube ads and sponsorships on all local Google Cast devices";
