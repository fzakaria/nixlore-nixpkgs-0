From: "axel simon" <git@axelsimon.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update vikunja.nix
Date: Mon, 28 Jul 2025 12:39:31 +0000
Message-ID: <429076.patch.25da73b4f256@nixpkgs.nixlore.dev>
In-Reply-To: <429076@nixpkgs.nixlore.dev>
References: <429076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429076/commits/25da73b4f256fb932aaf6a8f8f9b052e0106b353
X-GitHub-Login: axelsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Improve vikunja.settings example, to clarify that the options should be set as an nix attribute set, not literal YAML.
---
 nixos/modules/services/web-apps/vikunja.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/vikunja.nix b/nixos/modules/services/web-apps/vikunja.nix
index c273cccff1e5..e4c60c75bac5 100644
--- a/nixos/modules/services/web-apps/vikunja.nix
+++ b/nixos/modules/services/web-apps/vikunja.nix
@@ -55,10 +55,16 @@ in
       type = format.type;
       default = { };
       description = ''
-        Vikunja configuration. Refer to
-        <https://vikunja.io/docs/config-options/>
+        Vikunja configuration, as a Nix attribute set. 
+        Refer to <https://vikunja.io/docs/config-options/>
         for details on supported values.
       '';
+      example = lib.literalExpression
+        "{
+          service.timezone = "GMT";
+          service.enablecaldav = true;
+          sentry.enable = true;
+        }";
     };
     database = {
       type = mkOption {
