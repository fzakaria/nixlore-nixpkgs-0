From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] serverpod_cli: modernize
Date: Mon, 16 Feb 2026 18:51:01 +0000
Message-ID: <491116.patch.6fb50ec5eaa4@nixpkgs.nixlore.dev>
In-Reply-To: <491116@nixpkgs.nixlore.dev>
References: <491116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491116/commits/6fb50ec5eaa4c3eb8426101533cab2827dd4e56f
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/se/serverpod_cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/serverpod_cli/package.nix b/pkgs/by-name/se/serverpod_cli/package.nix
index 51d03f98c952..243834b20421 100644
--- a/pkgs/by-name/se/serverpod_cli/package.nix
+++ b/pkgs/by-name/se/serverpod_cli/package.nix
@@ -14,7 +14,7 @@ buildDartApplication rec {
   src = fetchFromGitHub {
     owner = "serverpod";
     repo = "serverpod";
-    rev = version;
+    tag = version;
     hash = "sha256-4vpZiqvzhcAziElfzssw4bLYTO5/dhai3C8LEpn0eAo=";
   };
 
@@ -50,7 +50,7 @@ buildDartApplication rec {
 
   passthru.updateScript = ./update.sh;
 
-  meta = with lib; {
+  meta = {
     mainProgram = "serverpod";
     homepage = "https://serverpod.dev";
     description = "Command line tools for Serverpod";
@@ -63,7 +63,7 @@ buildDartApplication rec {
       and you can host your server anywhere.
     '';
     changelog = "https://raw.githubusercontent.com/serverpod/serverpod/${version}/CHANGELOG.md";
-    license = licenses.bsd3;
+    license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ KristijanZic ];
   };
 }
