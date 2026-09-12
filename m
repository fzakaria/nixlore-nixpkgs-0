From: "Achim Schneider" <achim.schneider@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/jellyfin: write <QsvDevice> instead of <OpenclDevice> for qsv
Date: Sat, 12 Sep 2026 03:29:28 +0000
Message-ID: <562462.patch.bc0701d910b4@nixpkgs.nixlore.dev>
In-Reply-To: <562462@nixpkgs.nixlore.dev>
References: <562462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562462/commits/bc0701d910b4fda320c1749bb7adfb5b343de6f3
X-GitHub-Login: achimcc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

services.jellyfin.hardwareAcceleration.device is silently dropped when
type = "qsv": the module writes the path into an <OpenclDevice> element,
which does not exist in Jellyfin's EncodingOptions. The device ends up
unset, and Jellyfin picks a card by vendor id instead of by configuration.
---
 nixos/modules/services/misc/jellyfin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
index 7a6c5dae8536..7859144c81ae 100644
--- a/nixos/modules/services/misc/jellyfin.nix
+++ b/nixos/modules/services/misc/jellyfin.nix
@@ -48,7 +48,7 @@ let
       ) "<VaapiDevice>${escapeXML cfg.hardwareAcceleration.device}</VaapiDevice>"}
       ${optionalString (
         cfg.hardwareAcceleration.type == "qsv" && cfg.hardwareAcceleration.device != null
-      ) "<OpenclDevice>${escapeXML cfg.hardwareAcceleration.device}</OpenclDevice>"}
+      ) "<QsvDevice>${escapeXML cfg.hardwareAcceleration.device}</QsvDevice>"}
       <EncodingThreadCount>${
         if cfg.transcoding.threadCount != null then toString cfg.transcoding.threadCount else "-1"
       }</EncodingThreadCount>
