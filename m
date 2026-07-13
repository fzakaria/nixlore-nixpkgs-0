From: "Philip White" <philip@0xfff.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/frigate: document roles-vs-enabled distinction and config ephemerality
Date: Mon, 13 Jul 2026 03:27:26 +0000
Message-ID: <541301.patch.dcd1519b18cc@nixpkgs.nixlore.dev>
In-Reply-To: <541301@nixpkgs.nixlore.dev>
References: <541301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541301/commits/dcd1519b18ccba642e8b7ab7e83a100305b52fab
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GLM-5.2 in Pi Coding Agent with Kagi Search MCP
---
 nixos/modules/services/video/frigate.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 9f30265e8322..05e450a91d36 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -89,7 +89,10 @@ let
                     "record"
                   ];
                   description = ''
-                    List of roles for this stream
+                    List of roles for this stream.
+
+                    Assigning the role does not enable that feature; it must also
+                    be enabled in the camera configuration.
                   '';
                 };
               };
@@ -272,6 +275,15 @@ in
       description = ''
         Frigate configuration as a nix attribute set.
 
+        The configuration file served to Frigate is generated from this
+        option and copied to {file}`/run/frigate/frigate.yml` every time
+        `frigate.service` starts.
+
+        Making changes in the web UI can still be useful for developing a
+        configuration interactively, such as drawing bounding boxes or masks.
+        However, to persist these, they need to be integrated back into
+        {option}`services.frigate.settings` before restarting Frigate.
+
         See the project documentation for how to configure frigate.
         - [Creating a config file](https://docs.frigate.video/guides/getting_started)
         - [Configuration reference](https://docs.frigate.video/configuration/index)
