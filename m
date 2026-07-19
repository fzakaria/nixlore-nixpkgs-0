From: "Cyril Dettling" <cyril.dettling@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] aeroflare: apply review suggestion to remove the with lib; statement
Date: Sun, 19 Jul 2026 18:01:41 +0000
Message-ID: <543567.patch.56f95c1ea4db@nixpkgs.nixlore.dev>
In-Reply-To: <543567@nixpkgs.nixlore.dev>
References: <543567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543567/commits/56f95c1ea4dbfc2f5c805ab3211553105886f2ff
X-GitHub-Login: ItzEmoji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nico Felbinger <26925347+felbinger@users.noreply.github.com>
---
 pkgs/by-name/ae/aeroflare/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ae/aeroflare/package.nix b/pkgs/by-name/ae/aeroflare/package.nix
index 3111adbced54..f01d1ee4fe33 100644
--- a/pkgs/by-name/ae/aeroflare/package.nix
+++ b/pkgs/by-name/ae/aeroflare/package.nix
@@ -31,12 +31,12 @@ buildGoModule (finalAttrs: {
   ];
   versionCheckProgramArg = "version";
 
-  meta = with lib; {
+  meta = {
     description = "OCI-based Nix-Binary-Cache written in Go";
     homepage = "https://github.com/itzemoji/aeroflare";
     changelog = "https://github.com/itzemoji/aeroflare/blob/${finalAttrs.version}/CHANGELOG.md";
-    platforms = platforms.unix;
-    license = licenses.gpl3Only;
+    platforms = lib.platforms.unix;
+    license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ itzemoji ];
     mainProgram = "aeroflare";
   };
