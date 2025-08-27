From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] python-qt: disable vulnerable qtwebengine by default
Date: Wed, 27 Aug 2025 13:25:19 +0000
Message-ID: <437521.patch.a8274bd8f877@nixpkgs.nixlore.dev>
In-Reply-To: <437521@nixpkgs.nixlore.dev>
References: <437521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437521/commits/a8274bd8f877ad175a2aef118528cbce82565260
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

webengine is optional:

```
extensions/PythonQt_QtAll/PythonQt_QtAll.pro
24:  qtHaveModule(webenginewidgets):CONFIG += PythonQtWebEngineWidgets
```

So disable it by default to fix build
following https://github.com/NixOS/nixpkgs/pull/435067
---
 pkgs/development/libraries/python-qt/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/python-qt/default.nix b/pkgs/development/libraries/python-qt/default.nix
index 7b70c94c1872..ea8baf25eea5 100644
--- a/pkgs/development/libraries/python-qt/default.nix
+++ b/pkgs/development/libraries/python-qt/default.nix
@@ -7,6 +7,8 @@
   qtwebengine,
   qtxmlpatterns,
   qttools,
+
+  withWebengine ? false, # vulnerable, so disabled by default
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -24,6 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
     qmake
     qttools
     qtxmlpatterns
+  ]
+  ++ lib.optionals withWebengine [
     qtwebengine
   ];
 
