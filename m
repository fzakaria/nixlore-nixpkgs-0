From: "Thejesh" <35212698+thejesh23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/httpd: don't write access log when logFormat is "none"
Date: Sat, 07 Nov 2026 21:11:49 +0000
Message-ID: <584694.patch.cdf9721f458d@nixpkgs.nixlore.dev>
In-Reply-To: <584694@nixpkgs.nixlore.dev>
References: <584694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584694/commits/cdf9721f458d9001950c3ee3664cd8654df6ca53
X-GitHub-Login: thejesh23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CustomLog directive was emitted unconditionally, so with
logFormat = "none" Apache treated "none" as a literal format string
and appended "none" to access.log on every request. Log rotation is
also disabled in that case, so the file grew without bound.

Assisted-by: Claude Code (claude-opus-5-5)
---
 nixos/modules/services/web-servers/apache-httpd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
index 5232dc0adc9e..5575fb1a3b6a 100644
--- a/nixos/modules/services/web-servers/apache-httpd/default.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/default.nix
@@ -123,7 +123,7 @@ let
       cfg.logFormat == "custom"
     ) "LogFormat ${lib.strings.escapeNixString cfg.customLogFormat} custom"}
 
-    CustomLog ${cfg.logDir}/access.log ${cfg.logFormat}
+    ${optionalString (cfg.logFormat != "none") "CustomLog ${cfg.logDir}/access.log ${cfg.logFormat}"}
   '';
 
   browserHacks = ''
