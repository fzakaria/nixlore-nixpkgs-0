From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weasis: move icons to spec-compliant location
Date: Tue, 17 Feb 2026 03:55:30 +0000
Message-ID: <491265.patch.4152e5e4d8f1@nixpkgs.nixlore.dev>
In-Reply-To: <491265@nixpkgs.nixlore.dev>
References: <491265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491265/commits/4152e5e4d8f1a5d8f0644511e42a53462d7502d8
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weasis/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/weasis/package.nix b/pkgs/by-name/we/weasis/package.nix
index 99dc623a9753..664e45982fba 100644
--- a/pkgs/by-name/we/weasis/package.nix
+++ b/pkgs/by-name/we/weasis/package.nix
@@ -81,10 +81,10 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
   ''
   + lib.optionalString stdenv.isLinux ''
-    mkdir -p $out/{bin,opt/Weasis,share/{applications,pixmaps}}
+    mkdir -p $out/{bin,opt/Weasis,share/{applications,icons/hicolor/64x64/apps}}
 
     mv weasis-${platform}-jdk${lib.versions.major jdk25.version}-${finalAttrs.version}/Weasis/* $out/opt/Weasis
-    mv $out/opt/Weasis/lib/*.png $out/share/pixmaps/
+    mv $out/opt/Weasis/lib/*.png $out/share/icons/hicolor/64x64/apps
 
     for bin in $out/opt/Weasis/bin/*; do
       makeWrapper $bin $out/bin/$(basename $bin) \
