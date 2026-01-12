From: =?utf-8?q?Bastian_K=C3=B6cher?= <info@kchr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6.qtwebengine: Fix incorrect shebang at build time
Date: Mon, 12 Jan 2026 20:20:06 +0000
Message-ID: <479469.patch.8122b8ab5879@nixpkgs.nixlore.dev>
In-Reply-To: <479469@nixpkgs.nixlore.dev>
References: <479469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479469/commits/8122b8ab5879a1841d69373ae3dfa916635c3de6
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build was failing with:
```
sh: /build/qtwebengine-everywhere-src-6.10.1/build/linker_ulimit.sh: /bin/bash: bad interpreter: No such file or directory
```
---
 .../development/libraries/qt-6/modules/qtwebengine/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index 9f2271ceace4..f5be14d9f836 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -144,6 +144,9 @@ qtModule {
     substituteInPlace cmake/Functions.cmake \
       --replace "/bin/bash" "${buildPackages.bash}/bin/bash"
 
+    substituteInPlace cmake/QtConfigureHelpers.cmake \
+      --replace "/bin/bash" "${buildPackages.bash}/bin/bash"
+
     # Patch library paths in sources
     substituteInPlace src/core/web_engine_library_info.cpp \
       --replace "QLibraryInfo::path(QLibraryInfo::DataPath)" "\"$out\"" \
