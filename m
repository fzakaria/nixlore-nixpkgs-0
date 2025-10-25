From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qscreenshot: fix build with cmake4
Date: Sat, 25 Oct 2025 12:44:13 +0000
Message-ID: <455531.patch.ec3410f6b768@nixpkgs.nixlore.dev>
In-Reply-To: <455531@nixpkgs.nixlore.dev>
References: <455531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455531/commits/ec3410f6b768c8ec9388cd7c8e1adf222b7279cb
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qs/qscreenshot/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/qs/qscreenshot/package.nix b/pkgs/by-name/qs/qscreenshot/package.nix
index 9c8beae294a3..c6356a75b665 100644
--- a/pkgs/by-name/qs/qscreenshot/package.nix
+++ b/pkgs/by-name/qs/qscreenshot/package.nix
@@ -27,6 +27,12 @@ stdenv.mkDerivation {
     libsForQt5.qtbase
     libsForQt5.qtx11extras
   ];
+
+  postPatch = ''
+    substituteInPlace qScreenshot/{CMakeLists.txt,cmake/modules/version.cmake} \
+      --replace-fail "cmake_minimum_required( VERSION 3.2.0 )" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   meta = with lib; {
     description = "Simple creation and editing of screenshots";
     mainProgram = "qScreenshot";
