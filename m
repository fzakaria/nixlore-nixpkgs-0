From: "Bryan Honof" <bryanhonof@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] home-assistant: ignore Pydantic deprecation warnigns for mcp package
Date: Sun, 27 Jul 2025 00:24:49 +0000
Message-ID: <428733.patch.7f41f985d980@nixpkgs.nixlore.dev>
In-Reply-To: <428733@nixpkgs.nixlore.dev>
References: <428733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428733/commits/7f41f985d980dbd9bed0b57de67eb3885bcc77a4
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We bumped the python3Packages.mcp package, and were able to remove this set of
flags due to the Pydantic library also being updated. However, since
home-assistant still seems to be using 1.5.0, and overriding it here, these
flags are still needed in this particular case.
---
 pkgs/servers/home-assistant/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 07f5c52d45f7..6d91fdd0b4ae 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -147,6 +147,10 @@ let
           tag = "v${version}";
           hash = "sha256-Z2NN6k4mD6NixDON1MUOELpBZW9JvMvFErcCbFPdg2o=";
         };
+        pytestFlagsArray = [
+          "-W"
+          "ignore::pydantic.warnings.PydanticDeprecatedSince211"
+        ];
       });
 
       notifications-android-tv = super.notifications-android-tv.overridePythonAttrs (oldAttrs: rec {
