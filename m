From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qgis+qgis-ltr: fix top level package pname
Date: Tue, 26 Aug 2025 13:25:31 +0000
Message-ID: <437112.patch.e0457e283bf7@nixpkgs.nixlore.dev>
In-Reply-To: <437112@nixpkgs.nixlore.dev>
References: <437112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437112/commits/e0457e283bf7d0406b5ac2032c9a260f5f25263d
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use pname instead of name which will result in name being automatically
set to "${pname}-${version}".

```
qgis.pname
"qgis"
```

```
qgis.name
"qgis-3.44.1"
```
---
 pkgs/applications/gis/qgis/default.nix | 4 ++--
 pkgs/applications/gis/qgis/ltr.nix     | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/gis/qgis/default.nix b/pkgs/applications/gis/qgis/default.nix
index 46b83449e02b..74d5d6f732ce 100644
--- a/pkgs/applications/gis/qgis/default.nix
+++ b/pkgs/applications/gis/qgis/default.nix
@@ -19,10 +19,10 @@ let
     withWebKit = withWebKit;
   };
 in
-symlinkJoin rec {
 
+symlinkJoin {
   inherit (qgis-unwrapped) version src;
-  name = "qgis-${version}";
+  pname = "qgis";
 
   paths = [ qgis-unwrapped ];
 
diff --git a/pkgs/applications/gis/qgis/ltr.nix b/pkgs/applications/gis/qgis/ltr.nix
index 2a2c6e730875..21d906debaa4 100644
--- a/pkgs/applications/gis/qgis/ltr.nix
+++ b/pkgs/applications/gis/qgis/ltr.nix
@@ -19,10 +19,10 @@ let
     withWebKit = withWebKit;
   };
 in
-symlinkJoin rec {
 
+symlinkJoin {
   inherit (qgis-ltr-unwrapped) version src;
-  name = "qgis-${version}";
+  pname = "qgis";
 
   paths = [ qgis-ltr-unwrapped ];
 
