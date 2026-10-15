From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emiluaPlugins.qt6: fix build
Date: Thu, 15 Oct 2026 16:08:29 +0000
Message-ID: <574515.patch.f51cd8b74046@nixpkgs.nixlore.dev>
In-Reply-To: <574515@nixpkgs.nixlore.dev>
References: <574515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574515/commits/f51cd8b740469d712e786a846dc3cfa10f84a40a
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

standarditemmodel.hpp uses std::mutex and std::lock_guard without
including <mutex>. Hydra has failed this package on Linux since
2026-09-14.

https://hydra.nixos.org/build/347790741

Assisted-by: Grok Build (Grok 4.7)
---
 pkgs/development/emilua-plugins/qt6/default.nix       |  5 +++++
 .../emilua-plugins/qt6/missing-mutex-include.patch    | 11 +++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/emilua-plugins/qt6/missing-mutex-include.patch

diff --git a/pkgs/development/emilua-plugins/qt6/default.nix b/pkgs/development/emilua-plugins/qt6/default.nix
index 1c43e3de9d48..d3567cc42e96 100644
--- a/pkgs/development/emilua-plugins/qt6/default.nix
+++ b/pkgs/development/emilua-plugins/qt6/default.nix
@@ -32,6 +32,11 @@ stdenv.mkDerivation rec {
     hash = "sha256-Ch99ntLreiOjACxyJVR4174sHJT8EYXzDGPdysqmBXM=";
   };
 
+  patches = [
+    # std::mutex and std::lock_guard are used here without <mutex>.
+    ./missing-mutex-include.patch
+  ];
+
   buildInputs = with qt6Packages; [
     qtbase
     qtdeclarative
diff --git a/pkgs/development/emilua-plugins/qt6/missing-mutex-include.patch b/pkgs/development/emilua-plugins/qt6/missing-mutex-include.patch
new file mode 100644
index 000000000000..64c9b1b4c2e9
--- /dev/null
+++ b/pkgs/development/emilua-plugins/qt6/missing-mutex-include.patch
@@ -0,0 +1,11 @@
+diff --git a/include/emilua_qt/standarditemmodel.hpp b/include/emilua_qt/standarditemmodel.hpp
+--- a/include/emilua_qt/standarditemmodel.hpp
++++ b/include/emilua_qt/standarditemmodel.hpp
+@@ -4,6 +4,7 @@
+ #pragma once
+ 
+ #include <QtGui/QStandardItemModel>
++#include <mutex>
+ #include <emilua_qt/workqueue.hpp>
+ 
+ class QCoreApplication;
