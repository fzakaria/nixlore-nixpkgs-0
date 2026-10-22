From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ha-mcp: include best-practice skills submodule
Date: Thu, 22 Oct 2026 00:57:37 +0000
Message-ID: <577143.patch.544aed7f2cfd@nixpkgs.nixlore.dev>
In-Reply-To: <577143@nixpkgs.nixlore.dev>
References: <577143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577143/commits/544aed7f2cfd7d4c7800ac353c81fdbadda23c7b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen that in a random tool call that the SKILL.md is missing.
After adding the submodule it can be found in:
  $out/lib/python3.14/site-packages/ha_mcp/resources/skills-vendor/skills/home-assistant-best-practices/
---
 pkgs/development/python-modules/ha-mcp/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ha-mcp/default.nix b/pkgs/development/python-modules/ha-mcp/default.nix
index 020f274b1566..94f2cc80f34d 100644
--- a/pkgs/development/python-modules/ha-mcp/default.nix
+++ b/pkgs/development/python-modules/ha-mcp/default.nix
@@ -26,7 +26,8 @@ buildPythonPackage (finalAttrs: {
     owner = "homeassistant-ai";
     repo = "ha-mcp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dS3Opv4DNl9a3FSnWk49pe+Ft05l0RoSoet9/gpYIAA=";
+    fetchSubmodules = true;
+    hash = "sha256-Ime1/iHhFLwMUg3IzWliMGxchwDAFmDt51zJdCnjxfM=";
   };
 
   build-system = [
