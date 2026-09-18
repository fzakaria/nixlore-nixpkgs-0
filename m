From: "Cryolitia PukNgae" <Cryolitia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] wsjtz: 2.0.16 -> 2.0.18, fix desktopitem to avoid against wsjtx
Date: Fri, 18 Sep 2026 16:12:05 +0000
Message-ID: <564641.patch.9d2df06bbd00@nixpkgs.nixlore.dev>
In-Reply-To: <564641@nixpkgs.nixlore.dev>
References: <564641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564641/commits/9d2df06bbd000460a2485f8a0d6c9c5b1cb99d73
X-GitHub-Login: fstracke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e7a98248f5ba18bb1ec90872ed9cb7819ead0244)
---
 pkgs/by-name/ws/wsjtz/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ws/wsjtz/package.nix b/pkgs/by-name/ws/wsjtz/package.nix
index a18366c48128..46cb703b9ee4 100644
--- a/pkgs/by-name/ws/wsjtz/package.nix
+++ b/pkgs/by-name/ws/wsjtz/package.nix
@@ -7,18 +7,22 @@
 wsjtx.overrideAttrs (
   finalAttrs: old: {
     pname = "wsjtz";
-    version = "2.0.16";
+    version = "2.0.18";
 
     src = fetchFromGitHub {
       owner = "sq9fve";
       repo = "wsjt-z";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-O7HHAr3am4bH4b/RldoaB9LWWhciUbDc+u+lPO60UUY=";
+      hash = "sha256-YxO4pSdKKeO0Ye7Ay/0gdjPvceLbC5eMQk1ZBh1ZHCw=";
     };
 
     postInstall = ''
       mv $out/bin/wsjtx $out/bin/wsjtz
       mv $out/bin/wsjtx_app_version $out/bin/wsjtz_app_version
+
+      substituteInPlace $out/share/applications/wsjtx.desktop \
+        --replace-fail "Exec=wsjtx" "Exec=wsjtz" \
+        --replace-fail "Name=wsjtx" "Name=wsjtz"
     '';
 
     meta = {
@@ -27,6 +31,7 @@ wsjtx.overrideAttrs (
       license = lib.licenses.gpl3Only;
       platforms = lib.platforms.linux;
       maintainers = with lib.maintainers; [
+        Cryolitia
         scd31
       ];
       mainProgram = "wsjtz";
