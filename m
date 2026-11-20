From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vala: enable structuredAttrs
Date: Fri, 20 Nov 2026 18:37:00 +0000
Message-ID: <590952.patch.4e0f2ef90366@nixpkgs.nixlore.dev>
In-Reply-To: <590952@nixpkgs.nixlore.dev>
References: <590952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590952/commits/4e0f2ef90366c8cd2a89aa69f40b6e158f52de81
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/vala/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/vala/default.nix b/pkgs/development/compilers/vala/default.nix
index 27119344a131..301ae9b10729 100644
--- a/pkgs/development/compilers/vala/default.nix
+++ b/pkgs/development/compilers/vala/default.nix
@@ -68,7 +68,7 @@ let
       # so add the build vala in nativeBuildInputs
       preBuild = lib.optionalString (
         disableGraphviz && (stdenv.buildPlatform == stdenv.hostPlatform)
-      ) "buildFlagsArray+=(\"VALAC=$(pwd)/compiler/valac\")";
+      ) "buildFlags+=(\"VALAC=$(pwd)/compiler/valac\")";
 
       outputs = [
         "out"
@@ -114,6 +114,8 @@ let
         };
       };
 
+      __structuredAttrs = true;
+
       meta = {
         description = "Compiler for GObject type system";
         homepage = "https://vala.dev";
