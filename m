From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPluginsUpdater: fix lint warnings
Date: Mon, 19 Jan 2026 16:15:18 +0000
Message-ID: <481678.patch.c9e71c3d1afd@nixpkgs.nixlore.dev>
In-Reply-To: <481678@nixpkgs.nixlore.dev>
References: <481678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481678/commits/c9e71c3d1afd4c7e25636254877c7774cb1c5d7c
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 .../applications/editors/vim/plugins/utils/get-plugins.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/utils/get-plugins.nix b/pkgs/applications/editors/vim/plugins/utils/get-plugins.nix
index 837a98fd62ee..4c874e98cda4 100644
--- a/pkgs/applications/editors/vim/plugins/utils/get-plugins.nix
+++ b/pkgs/applications/editors/vim/plugins/utils/get-plugins.nix
@@ -14,16 +14,15 @@ let
       "outputHash"
     ] value;
 
-  parse = name: value: {
-    pname = value.pname;
-    version = value.version;
+  parse = _name: value: {
+    inherit (value) pname version;
     homePage = value.meta.homepage;
     checksum =
       if hasChecksum value then
         {
           submodules = value.src.fetchSubmodules or false;
           sha256 = value.src.outputHash;
-          rev = value.src.rev;
+          inherit (value.src) rev;
         }
       else
         null;
