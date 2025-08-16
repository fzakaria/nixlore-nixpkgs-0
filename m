From: "linuxissuper" <m+nix@linuxistcool.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxqt-panel-profiles: 1.2 -> 1.3
Date: Sat, 16 Aug 2025 18:45:09 +0000
Message-ID: <434288.patch.a9557405ce24@nixpkgs.nixlore.dev>
In-Reply-To: <434288@nixpkgs.nixlore.dev>
References: <434288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434288/commits/a9557405ce242a390ff83a1f55b57ebfe0032756
X-GitHub-Login: linuxissuper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Masum Reza <50095635+JohnRTitor@users.noreply.github.com>
---
 pkgs/by-name/lx/lxqt-panel-profiles/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/lx/lxqt-panel-profiles/package.nix b/pkgs/by-name/lx/lxqt-panel-profiles/package.nix
index 6055982917c2..7a2293fc167a 100644
--- a/pkgs/by-name/lx/lxqt-panel-profiles/package.nix
+++ b/pkgs/by-name/lx/lxqt-panel-profiles/package.nix
@@ -13,14 +13,14 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "lxqt-panel-profiles";
-  version = "1.2";
+  version = "1.3";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "MrReplikant";
     repo = "lxqt-panel-profiles";
-    rev = version;
-    hash = "sha256-V76R3mWF/PgweMaDYTr6eJ3IDBsSJ8BSP5MYpKAWxM8=";
+    rev = "v${version}";
+    hash = "sha256-mI/Rg3YeK64R3cCn+xz4+CHZldGteZ4Id4h/YUcreW4=";
   };
 
   postPatch = ''
@@ -31,10 +31,10 @@ stdenv.mkDerivation rec {
 
     substituteInPlace usr/bin/lxqt-panel-profiles \
     --replace-fail "/bin/bash" "${bash}/bin/bash" \
-    --replace-fail "/usr/share/" "$out/share/" \
+    --replace-fail "/usr/lib/" "$out/lib/" \
     --replace-fail "python3" "${pythonWithPyqt6}/bin/python"
 
-    substituteInPlace usr/share/lxqt-panel-profiles/lxqt-panel-profiles.py \
+    substituteInPlace usr/lib/lxqt-panel-profiles/lxqt-panel-profiles.py \
     --replace-fail "qdbus6" "${qt6.qttools}/bin/qdbus"
   '';
 
