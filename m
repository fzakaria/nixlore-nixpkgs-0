From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phonon: fix build on x86_64-darwin
Date: Sun, 19 Apr 2026 19:35:39 +0000
Message-ID: <511531.patch.6af4828956b6@nixpkgs.nixlore.dev>
In-Reply-To: <511531@nixpkgs.nixlore.dev>
References: <511531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511531/commits/6af4828956b6b51eee12b51514b0bfebbab86c0e
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/phonon/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/phonon/default.nix b/pkgs/development/libraries/phonon/default.nix
index 2e04bf90440c..a80d4380cc55 100644
--- a/pkgs/development/libraries/phonon/default.nix
+++ b/pkgs/development/libraries/phonon/default.nix
@@ -75,6 +75,11 @@ stdenv.mkDerivation rec {
   '';
 
   postPatch = ''
+    # Widen ObjectDescriptionType to `int` so modern clang accepts the
+    # static_cast of VisualizationType as a constant expression.
+    substituteInPlace phonon/objectdescription.h \
+      --replace-fail 'enum ObjectDescriptionType' 'enum ObjectDescriptionType : int'
+
     sed -i PhononConfig.cmake.in \
         -e "/get_filename_component(rootDir/ s/^.*$//" \
         -e "/^set(PHONON_INCLUDE_DIR/ s|\''${rootDir}/||" \
