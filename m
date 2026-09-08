From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] godot3: 3.6.2 -> 3.6.3
Date: Tue, 08 Sep 2026 19:40:50 +0000
Message-ID: <561397.patch.99951f9ee5bf@nixpkgs.nixlore.dev>
In-Reply-To: <561397@nixpkgs.nixlore.dev>
References: <561397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561397/commits/99951f9ee5bf4d3481c3cf5f8e0ec60cbb4f939c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 58cec358eb4326d0295b33092efb9db9516dff1c)
---
 pkgs/development/tools/godot/3/default.nix                    | 4 ++--
 .../patches/gen_cs_glue_version.py/hardcodeGlueVersion.patch  | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/godot/3/default.nix b/pkgs/development/tools/godot/3/default.nix
index 858f1fae90fc..c7a4499234f6 100644
--- a/pkgs/development/tools/godot/3/default.nix
+++ b/pkgs/development/tools/godot/3/default.nix
@@ -33,14 +33,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "godot3";
-  version = "3.6.2";
+  version = "3.6.3";
   godotBuildDescription = "X11 tools";
 
   src = fetchFromGitHub {
     owner = "godotengine";
     repo = "godot";
     rev = "${finalAttrs.version}-stable";
-    hash = "sha256-loNjE+NmHniZ827Eb9MHSNo27F2LrURhWURjUq4d8xw=";
+    hash = "sha256-5MerJVY+SAri85mo2dbqxjDftpJJXzjsMAvlwidGEs4=";
   };
 
   # Fix PIE hardening: https://github.com/godotengine/godot/pull/50737
diff --git a/pkgs/development/tools/godot/3/mono/patches/gen_cs_glue_version.py/hardcodeGlueVersion.patch b/pkgs/development/tools/godot/3/mono/patches/gen_cs_glue_version.py/hardcodeGlueVersion.patch
index 1fc353e7cea3..0c6fa18d3e92 100644
--- a/pkgs/development/tools/godot/3/mono/patches/gen_cs_glue_version.py/hardcodeGlueVersion.patch
+++ b/pkgs/development/tools/godot/3/mono/patches/gen_cs_glue_version.py/hardcodeGlueVersion.patch
@@ -16,7 +16,7 @@ index 98bbb4d9be..5189f2551b 100644
 -            latest_mtime = mtime if mtime > latest_mtime else latest_mtime
 -
 -    glue_version = int(latest_mtime)  # The latest modified time will do for now
-+    glue_version = 1761170065
++    glue_version = 1787344265
  
      with open(version_header_dst, "w") as version_header:
          version_header.write("/* THIS FILE IS GENERATED DO NOT EDIT */\n")
