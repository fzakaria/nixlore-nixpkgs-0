From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] dblab: cleanup
Date: Sat, 16 May 2026 04:03:10 +0000
Message-ID: <520716.patch.5366e1400c8c@nixpkgs.nixlore.dev>
In-Reply-To: <520716@nixpkgs.nixlore.dev>
References: <520716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520716/commits/5366e1400c8c8e572e296ff68adf25d5a6daad14
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dblab/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/db/dblab/package.nix b/pkgs/by-name/db/dblab/package.nix
index e14c38a5e648..b10a9e1df54c 100644
--- a/pkgs/by-name/db/dblab/package.nix
+++ b/pkgs/by-name/db/dblab/package.nix
@@ -11,21 +11,30 @@ buildGoModule (finalAttrs: {
   src = fetchFromGitHub {
     owner = "danvergara";
     repo = "dblab";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-0tkIDWAub+wfoJ760m1kU7XYnGNner/zLtCod6UPF60=";
   };
 
   vendorHash = "sha256-B5wyERNUkJIrKjKET9HX3F43CFW6aBtzAarkAuhxw9o=";
 
-  ldflags = [ "-s -w -X main.version=${finalAttrs.version}" ];
+  ldflags = [
+    "-s"
+    "-X main.version=${finalAttrs.version}"
+  ];
 
   # some tests require network access
   doCheck = false;
 
   meta = {
     description = "Database client every command line junkie deserves";
+    longDescription = ''
+      Fast and lightweight interactive terminal-based UI application
+      for PostgreSQL, MySQL, SQLite, Oracle, and SQL Server.
+    '';
     homepage = "https://github.com/danvergara/dblab";
+    changelog = "https://github.com/danvergara/dblab/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ iamanaws ];
+    mainProgram = "dblab";
   };
 })
