From: "ElnuDev" <elnu@elnu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] everforest-gtk-theme: 0-unstable-2025-10-15 -> 0-unstable-2025-10-23, build themes
Date: Wed, 25 Mar 2026 03:36:18 +0000
Message-ID: <503242.patch.a19211597752@nixpkgs.nixlore.dev>
In-Reply-To: <503242@nixpkgs.nixlore.dev>
References: <503242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503242/commits/a19211597752e6f913ccfee4c6d48b1c3b01b0a7
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ev/everforest-gtk-theme/package.nix       | 40 ++++++++++++++++---
 1 file changed, 34 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ev/everforest-gtk-theme/package.nix b/pkgs/by-name/ev/everforest-gtk-theme/package.nix
index 7bb210b045fc..6a803f5a23d0 100644
--- a/pkgs/by-name/ev/everforest-gtk-theme/package.nix
+++ b/pkgs/by-name/ev/everforest-gtk-theme/package.nix
@@ -4,23 +4,30 @@
   fetchFromGitHub,
   gnome-themes-extra,
   gtk-engine-murrine,
+  jdupes,
+  sassc,
 }:
 
-stdenvNoCC.mkDerivation {
+stdenvNoCC.mkDerivation rec {
   pname = "everforest-gtk-theme";
-  version = "0-unstable-2025-10-15";
+  version = "0-unstable-2025-10-23";
 
   src = fetchFromGitHub {
     owner = "Fausto-Korpsvart";
     repo = "Everforest-GTK-Theme";
-    rev = "930a5dc57f7a06e8c6538d531544e41c56dbb27a";
-    hash = "sha256-mlJE7gVElWUjJIZnAL5ztchphmaU82llol+YdKqnSxg=";
+    rev = "9b8be4d6648ae9eaae3dd550105081f8c9054825";
+    hash = "sha256-XHO6NoXJwwZ8gBzZV/hJnVq5BvkEKYWvqLBQT00dGdE=";
   };
 
   propagatedUserEnvPkgs = [
     gtk-engine-murrine
   ];
 
+  nativeBuildInputs = [
+    jdupes
+    sassc
+  ];
+
   buildInputs = [
     gnome-themes-extra
   ];
@@ -29,9 +36,27 @@ stdenvNoCC.mkDerivation {
 
   installPhase = ''
     runHook preInstall
+
+    pushd themes/release
+    patchShebangs make-release.sh
+    # don't run last line of make-release.sh
+    # that packs all the theme variants into tarballs
+    sed -i '$d' make-release.sh
+    ./make-release.sh
+    # fix theme names to start with Everforest-
+    # rather than pname and version
+    for f in "${pname}-${version}-"*; do
+      mv "$f" "Everforest-''${f#${pname}-${version}-}"
+    done
+    popd
+
     mkdir -p "$out/share/"{themes,icons}
     cp -a icons/* "$out/share/icons/"
-    cp -a themes/* "$out/share/themes/"
+    mv themes/release/Everforest* "$out/share/themes/"
+
+    # hard link when possible
+    jdupes -L -r $out/share
+
     runHook postInstall
   '';
 
@@ -39,7 +64,10 @@ stdenvNoCC.mkDerivation {
     description = "Everforest colour palette for GTK";
     homepage = "https://github.com/Fausto-Korpsvart/Everforest-GTK-Theme";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ jn-sena ];
+    maintainers = with lib.maintainers; [
+      jn-sena
+      elnudev
+    ];
     platforms = lib.platforms.unix;
   };
 }
