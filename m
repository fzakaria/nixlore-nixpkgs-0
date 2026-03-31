From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] forgejo: Use stdenvNoCC instead of stdenv
Date: Tue, 31 Mar 2026 13:58:15 +0000
Message-ID: <505358.patch.368ccbfdae7c@nixpkgs.nixlore.dev>
In-Reply-To: <505358@nixpkgs.nixlore.dev>
References: <505358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505358/commits/368ccbfdae7ce7a08b1a08b18c188706e8493126
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

C compiler and linker are not required to build, so use stdenvNoCC.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/fo/forgejo/generic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo/generic.nix b/pkgs/by-name/fo/forgejo/generic.nix
index 7941ab8de3b5..6b57b2c74471 100644
--- a/pkgs/by-name/fo/forgejo/generic.nix
+++ b/pkgs/by-name/fo/forgejo/generic.nix
@@ -23,7 +23,7 @@
   sqliteSupport ? true,
   lndir,
   runCommand,
-  stdenv,
+  stdenvNoCC,
   fetchFromCodeberg,
   buildNpmPackage,
   writableTmpDirAsHomeHook,
@@ -195,7 +195,7 @@ buildGoModule rec {
     changelog = "https://codeberg.org/forgejo/forgejo/releases/tag/v${version}";
     license = lib.licenses.gpl3Plus;
     teams = [ lib.teams.forgejo ];
-    broken = stdenv.hostPlatform.isDarwin;
+    broken = stdenvNoCC.hostPlatform.isDarwin;
     mainProgram = "forgejo";
   };
 }
