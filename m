From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.macaulay2: uncouple version from macaulay2
Date: Wed, 11 Nov 2026 14:43:49 +0000
Message-ID: <586754.patch.42e93e5b495a@nixpkgs.nixlore.dev>
In-Reply-To: <586754@nixpkgs.nixlore.dev>
References: <586754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586754/commits/42e93e5b495ae3fc72b1e2337ef4cf745c48256e
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/macaulay2/default.nix       | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/macaulay2/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/macaulay2/default.nix
index ecf66cdd1c83..7ee4b5ff9646 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/macaulay2/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/macaulay2/default.nix
@@ -5,13 +5,17 @@
   writableTmpDirAsHomeHook,
   macaulay2,
 }:
+let
+  version = "1.26.06";
+in
 vimUtils.buildVimPlugin {
   pname = "macaulay2";
-  inherit (macaulay2) version;
+  inherit version;
 
   # we don't need the whole (rather large) repo
   src = fetchFromGitHub {
-    inherit (macaulay2.src) repo owner tag;
+    inherit (macaulay2.src) repo owner;
+    tag = "release-${version}";
     rootDir = "M2/Macaulay2/editors/vim";
     hash = "sha256-F/Vo8tOA/ZRczZJiUHY0Sr3ibRXHBLtqqSYIamqjk18=";
   };
