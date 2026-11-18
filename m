From: =?utf-8?q?Rolf_Schr=C3=B6der?= <rolf.schroeder@limbus-medtec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] corretto: fix bsdtar packaging
Date: Wed, 18 Nov 2026 15:10:10 +0000
Message-ID: <589952.patch.d92bd2a71e44@nixpkgs.nixlore.dev>
In-Reply-To: <589952@nixpkgs.nixlore.dev>
References: <589952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589952/commits/d92bd2a71e44a7a2730a145815580e68b53043e6
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/corretto/mk-corretto.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/compilers/corretto/mk-corretto.nix b/pkgs/development/compilers/corretto/mk-corretto.nix
index cb4e3aed4c5a..24a00afbbcbf 100644
--- a/pkgs/development/compilers/corretto/mk-corretto.nix
+++ b/pkgs/development/compilers/corretto/mk-corretto.nix
@@ -12,6 +12,7 @@
   jre-generate-cacerts,
   nixpkgs-openjdk-updater,
   extraConfig ? [ ],
+  libarchive,
   rsync,
   runCommand,
   testers,
@@ -56,6 +57,7 @@ jdk.overrideAttrs (
     nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [
       jdk
       gradle
+      libarchive # `bsdtar`
       rsync
     ];
 
@@ -130,6 +132,16 @@ jdk.overrideAttrs (
         # overrides Corretto's, and the nix-corretto-version specific flags in
         # extra_config come last and can override ours.
         gradleFlagsArray+=(-Pcorretto.extra_config="--with-cacerts-file=$NIX_BUILD_TOP/cacerts-gen/cacerts ${extra_config}")
+
+        # The tar packaging expects commitId.txt, which git checkouts don't
+        # have.
+        substituteInPlace build.gradle --replace-warn "'README.md', 'commitId.txt', 'version.txt'" "'README.md', 'version.txt'"
+
+        # The tar packaging also expects README.JAVASE, which is missing too.
+        # N.B.: build.gradle says
+        # "If this is a certified release build, exclude the README.JAVASE file"
+        # The Nix build is not "certified" but we do not have that file anyhow.
+        gradleFlagsArray+=(-Pcorretto.excludeReadmeJavaSE=true)
       '';
 
     # since we dontConfigure, we must run this manually
