From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] home-assistant: pin xmltodict at 0.15.1
Date: Fri, 14 Nov 2025 22:44:07 +0000
Message-ID: <461743.patch.49b7b034ab9e@nixpkgs.nixlore.dev>
In-Reply-To: <461743@nixpkgs.nixlore.dev>
References: <461743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461743/commits/49b7b034ab9e96432f580a93fddc5654d43a92c2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

API changes in xmltodict 1.0 breaks the georss component dependencies.
---
 pkgs/servers/home-assistant/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 155209209811..adea8b1a0751 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -263,6 +263,18 @@ let
         };
       };
 
+      # xmltodict>=1.0 not compatible with georss-client and aio-georss-client
+      # https://github.com/exxamalte/python-aio-georss-client/issues/63
+      xmltodict = super.xmltodict.overridePythonAttrs rec {
+        version = "0.15.1";
+        src = fetchFromGitHub {
+          owner = "martinblech";
+          repo = "xmltodict";
+          tag = "v${version}";
+          hash = "sha256-j3shoXjAoAWFd+7k+0w6eoNygS2wkbhDkIq7QG+TmSM=";
+        };
+      };
+
       # internal python packages only consumed by home-assistant itself
       hass-web-proxy-lib = self.callPackage ./python-modules/hass-web-proxy-lib { };
       home-assistant-frontend = self.callPackage ./frontend.nix { };
