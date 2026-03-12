From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] home-assistant-custom-lovelace-modules.schedular-card: remove with lib
Date: Thu, 12 Mar 2026 13:20:36 +0000
Message-ID: <499258.patch.583b9d0ba9a4@nixpkgs.nixlore.dev>
In-Reply-To: <499258@nixpkgs.nixlore.dev>
References: <499258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499258/commits/583b9d0ba9a41ca175b00092a4341856a36940a0
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/scheduler-card/package.nix      | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/scheduler-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/scheduler-card/package.nix
index ff130ee44711..e89d39563a2f 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/scheduler-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/scheduler-card/package.nix
@@ -34,11 +34,11 @@ buildNpmPackage rec {
 
   passthru.entrypoint = "scheduler-card.js";
 
-  meta = with lib; {
+  meta = {
     description = "HA Lovelace card for control of scheduler entities";
     homepage = "https://github.com/nielsfaber/scheduler-card";
     changelog = "https://github.com/nielsfaber/scheduler-card/releases/tag/v${version}";
-    maintainers = with maintainers; [ SuperSandro2000 ];
-    license = licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+    license = lib.licenses.gpl3Plus;
   };
 }
