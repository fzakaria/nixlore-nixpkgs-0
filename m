From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.georss-ingv-centro-nazionale-terremoti-client: mark as broken
Date: Fri, 28 Nov 2025 18:56:21 +0000
Message-ID: <466023.patch.0c3ac64df4c6@nixpkgs.nixlore.dev>
In-Reply-To: <466023@nixpkgs.nixlore.dev>
References: <466023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466023/commits/0c3ac64df4c6363dd8295d019457b1bcba0538f5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sends an incompatible format to georss_client.xml_parser

(cherry picked from commit f8d34efc6d53e772bbeaf64379bfb2a6ac279c59)
---
 .../georss-ingv-centro-nazionale-terremoti-client/default.nix    | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/georss-ingv-centro-nazionale-terremoti-client/default.nix b/pkgs/development/python-modules/georss-ingv-centro-nazionale-terremoti-client/default.nix
index 18cffa618f73..d94fbbdf7a66 100644
--- a/pkgs/development/python-modules/georss-ingv-centro-nazionale-terremoti-client/default.nix
+++ b/pkgs/development/python-modules/georss-ingv-centro-nazionale-terremoti-client/default.nix
@@ -36,5 +36,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/exxamalte/python-georss-ingv-centro-nazionale-terremoti-client/releases/tag/v${version}";
     license = with licenses; [ asl20 ];
     maintainers = with maintainers; [ fab ];
+    broken = true; # Sends a dict to georss_client.xml_parser which expects a string or character stream
   };
 }
