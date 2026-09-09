From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/librespeed: use structuredAttrs instead of passAsFile
Date: Wed, 09 Sep 2026 17:20:17 +0000
Message-ID: <561669.patch.fcb300f9e037@nixpkgs.nixlore.dev>
In-Reply-To: <561669@nixpkgs.nixlore.dev>
References: <561669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561669/commits/fcb300f9e03790da59895fb50183f5666ff13a77
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/librespeed.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/librespeed.nix b/nixos/modules/services/web-apps/librespeed.nix
index 15e7a19047d9..57274d278509 100644
--- a/nixos/modules/services/web-apps/librespeed.nix
+++ b/nixos/modules/services/web-apps/librespeed.nix
@@ -28,12 +28,12 @@ let
           ]}
           }
         '';
-        passAsFile = [ "serversList" ];
+        __structuredAttrs = true;
       }
       ''
         cp -r ${cfg.package}/assets $out
         chmod +w "$out/servers_list.js"
-        cp "$serversListPath" "$out/servers_list.js"
+        printf "%s" "$serversList" > "$out/servers_list.js"
         substitute ${cfg.package}/assets/index.html $out/index.html \
           --replace-fail "s.setParameter(\"telemetry_level\",\"basic\"); //enable telemetry" "override_settings();" \
           --replace-fail "LibreSpeed Example" ${lib.escapeShellArg (lib.escapeXML cfg.frontend.pageTitle)} \
