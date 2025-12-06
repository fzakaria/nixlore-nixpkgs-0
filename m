From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mission-center: avoid double wrapping
Date: Sat, 06 Dec 2025 00:53:30 +0000
Message-ID: <468282.patch.ba43f2898387@nixpkgs.nixlore.dev>
In-Reply-To: <468282@nixpkgs.nixlore.dev>
References: <468282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468282/commits/ba43f28983871e481d2f88d8bd3c1e0d59a737d5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mission-center/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/mi/mission-center/package.nix b/pkgs/by-name/mi/mission-center/package.nix
index 8053f85768fd..73927cfde807 100644
--- a/pkgs/by-name/mi/mission-center/package.nix
+++ b/pkgs/by-name/mi/mission-center/package.nix
@@ -179,8 +179,14 @@ stdenv.mkDerivation (finalAttrs: {
   versionCheckProgram = "${placeholder "out"}/bin/missioncenter";
   doInstallCheck = true;
 
+  dontWrapGApps = true;
+
   postFixup = ''
+    wrapProgram $out/bin/missioncenter \
+      "''${gappsWrapperArgs[@]}"
+
     wrapProgram $out/bin/missioncenter-magpie \
+      "''${gappsWrapperArgs[@]}" \
       --prefix LD_LIBRARY_PATH : "${
         lib.makeLibraryPath [
           # Make sure libGL libvulkan can be found by dlopen()
