From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/apache-httpd: escape hostName in logging directives
Date: Thu, 15 Oct 2026 14:11:33 +0000
Message-ID: <574473.patch.a634012cc2d0@nixpkgs.nixlore.dev>
In-Reply-To: <574473@nixpkgs.nixlore.dev>
References: <574473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574473/commits/a634012cc2d0dd54d8432b8d0d9b352cdec6ccfa
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hostName can optionally start with https://, which would result in
invalid logging file paths.

Sanitize slashes from the file path.
---
 nixos/modules/services/web-servers/apache-httpd/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
index f102db4b3c0d..69e5b27f3b29 100644
--- a/nixos/modules/services/web-servers/apache-httpd/default.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/default.nix
@@ -248,6 +248,8 @@ let
       </VirtualHost>
     '';
 
+  escapeFileName = replaceString "/" "-";
+
   mkVHostCommonConf =
     hostOpts:
     let
@@ -281,8 +283,8 @@ let
     in
     ''
       ${optionalString cfg.logPerVirtualHost ''
-        ErrorLog ${cfg.logDir}/error-${hostOpts.hostName}.log
-        CustomLog ${cfg.logDir}/access-${hostOpts.hostName}.log ${hostOpts.logFormat}
+        ErrorLog ${cfg.logDir}/error-${escapeFileName hostOpts.hostName}.log
+        CustomLog ${cfg.logDir}/access-${escapeFileName hostOpts.hostName}.log ${hostOpts.logFormat}
       ''}
 
       ${optionalString (hostOpts.robotsEntries != "") ''
