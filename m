From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] u3-tool: modernize
Date: Sun, 26 Jul 2026 21:28:06 +0000
Message-ID: <546073.patch.75417cf0ff12@nixpkgs.nixlore.dev>
In-Reply-To: <546073@nixpkgs.nixlore.dev>
References: <546073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546073/commits/75417cf0ff12d27cbacb1521b3cad095bfb482b9
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/u3/u3-tool/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/u3/u3-tool/package.nix b/pkgs/by-name/u3/u3-tool/package.nix
index dc59600c2601..4f0e43f597fd 100644
--- a/pkgs/by-name/u3/u3-tool/package.nix
+++ b/pkgs/by-name/u3/u3-tool/package.nix
@@ -10,13 +10,16 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "u3-tool";
   version = "1.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   enableParallelBuilding = true;
 
   src = fetchFromGitHub {
     # original sourceforge mirror does not provide direct access to tag 1.0
     owner = "marcusrugger";
     repo = "u3-tool";
-    rev = "${finalAttrs.pname}-${finalAttrs.version}";
+    tag = "u3-tool-${finalAttrs.version}";
     hash = "sha256-c3cfWUUT5lwy8OedAtwvhuNEa5hgfwrKGJPY/zAlALw=";
   };
 
