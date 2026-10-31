From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qgroundcontrol: fix build with GCC 16
Date: Sat, 31 Oct 2026 00:37:39 +0000
Message-ID: <581204.patch.f2f28a66e25f@nixpkgs.nixlore.dev>
In-Reply-To: <581204@nixpkgs.nixlore.dev>
References: <581204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581204/commits/f2f28a66e25fe383a3015ad707eab8ae1cde256c
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream adds -Werror for linux-g++, and GCC 16's -Wunused-but-set-variable
now warns on the increment-only actual_count in QGCTileCacheWorker.cpp.

Fixes #580600
---
 pkgs/by-name/qg/qgroundcontrol/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/qg/qgroundcontrol/package.nix b/pkgs/by-name/qg/qgroundcontrol/package.nix
index 8f067a131009..f9e26a72105d 100644
--- a/pkgs/by-name/qg/qgroundcontrol/package.nix
+++ b/pkgs/by-name/qg/qgroundcontrol/package.nix
@@ -96,6 +96,12 @@ stdenv.mkDerivation rec {
     ./disable-bad-message.patch
   ];
 
+  # -Werror breaks the build with newer compilers, e.g. GCC 16's
+  # -Wunused-but-set-variable in QGCTileCacheWorker.cpp
+  postPatch = ''
+    substituteInPlace QGCCommon.pri --replace-fail "-Werror " ""
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
