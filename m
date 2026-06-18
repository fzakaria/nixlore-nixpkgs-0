From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pretalx: exclude SC1091 for pretalx-manage
Date: Thu, 18 Jun 2026 12:55:23 +0000
Message-ID: <532970.patch.46e58bbc0020@nixpkgs.nixlore.dev>
In-Reply-To: <532970@nixpkgs.nixlore.dev>
References: <532970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532970/commits/46e58bbc0020df96320383da3069387f75b52c52
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapper sources environment files that may or may not be available
at build time.
---
 nixos/modules/services/web-apps/pretalx.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/web-apps/pretalx.nix b/nixos/modules/services/web-apps/pretalx.nix
index c67910f03fb6..16fc6f090983 100644
--- a/nixos/modules/services/web-apps/pretalx.nix
+++ b/nixos/modules/services/web-apps/pretalx.nix
@@ -48,6 +48,10 @@ let
         }
       } -- ${lib.getExe' pythonEnv "pretalx-manage"} "$@"
     '';
+    excludeShellChecks = [
+      # Not following: /run/agenix/pretalx-env was not specified as input
+      "SC1091"
+    ];
   };
 in
 
