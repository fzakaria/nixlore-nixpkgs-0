From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/freshrss: add api.enable option
Date: Mon, 03 Nov 2025 11:14:12 +0000
Message-ID: <458075.patch.e885a9bf76ff@nixpkgs.nixlore.dev>
In-Reply-To: <458075@nixpkgs.nixlore.dev>
References: <458075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458075/commits/e885a9bf76ff6458a6bd79d9c617fdb977d3e5fd
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a new `services.freshrss.api.enable` option to enable API access
for mobile apps and third-party clients.

When enabled, this passes `--api-enabled` to the FreshRSS reconfigure
script, allowing access to the Google Reader API and Fever API endpoints.

Users must still set individual API passwords in their profile settings.
---
 nixos/modules/services/web-apps/freshrss.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
index 786961827312..758807b3c9b8 100644
--- a/nixos/modules/services/web-apps/freshrss.nix
+++ b/nixos/modules/services/web-apps/freshrss.nix
@@ -193,6 +193,8 @@ in
       default = "form";
       description = "Authentication type for FreshRSS.";
     };
+
+    api.enable = mkEnableOption "API access for mobile apps and third-party clients (Google Reader API and Fever API). Users must set individual API passwords in their profile settings";
   };
 
   config =
@@ -325,6 +327,7 @@ in
               "--base-url" = ''"${cfg.baseUrl}"'';
               "--language" = ''"${cfg.language}"'';
               "--db-type" = ''"${cfg.database.type}"'';
+              ${if cfg.api.enable then "--api-enabled" else null} = "";
               # The following attributes are optional depending on the type of
               # database.  Those that evaluate to null on the left hand side
               # will be omitted.
