From: "VykosMolt" <illjaesterhazy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] peazip: replace the backend patch with a substitution
Date: Sat, 05 Sep 2026 11:49:08 +0000
Message-ID: <560192.patch.ee9820159e9b@nixpkgs.nixlore.dev>
In-Reply-To: <560192@nixpkgs.nixlore.dev>
References: <560192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560192/commits/ee9820159e9bc65f0ff144593a2f8443345169a6
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PeaZip falls back to sys7zlin:=0 when conf.txt ends before the backend
setting. Default it to HSYSBIN instead, which the recipe already forces
to 2. This drops the patch file and the CRLF conversion.

Assisted-by: Claude Code (Claude Opus 5.5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/pe/peazip/package.nix            | 11 +++-------
 .../pe/peazip/system-backend-default.patch    | 21 -------------------
 2 files changed, 3 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/by-name/pe/peazip/system-backend-default.patch

diff --git a/pkgs/by-name/pe/peazip/package.nix b/pkgs/by-name/pe/peazip/package.nix
index cfd0a848a490..6bc850b1ce39 100644
--- a/pkgs/by-name/pe/peazip/package.nix
+++ b/pkgs/by-name/pe/peazip/package.nix
@@ -34,16 +34,11 @@ stdenv.mkDerivation (finalAttrs: {
   };
   sourceRoot = "${finalAttrs.src.name}/peazip-sources";
 
-  # The upstream Pascal source uses CRLF line endings.
-  prePatch = ''
-    sed -i 's/\r$//' dev/peach.pas
-  '';
-
-  patches = [ ./system-backend-default.patch ];
-
   postPatch = ''
     # set it to use compression programs from $PATH
-    substituteInPlace dev/peach.pas --replace-fail "  HSYSBIN       = 0;" "  HSYSBIN       = 2;"
+    substituteInPlace dev/peach.pas \
+      --replace-fail "  HSYSBIN       = 0;" "  HSYSBIN       = 2;" \
+      --replace-fail "sys7zlin:=0;" "sys7zlin:=HSYSBIN;"
   '';
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/pe/peazip/system-backend-default.patch b/pkgs/by-name/pe/peazip/system-backend-default.patch
deleted file mode 100644
index 6408244ade8f..000000000000
--- a/pkgs/by-name/pe/peazip/system-backend-default.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-Apply Nix's system-backend policy before reading the configuration.
-
-An incomplete configuration can fail before readconf_defaults applies
-HSYSBIN, leaving all compression backends in application-relative mode.
-Nixpkgs sets HSYSBIN=2, so initialize the policy and disable its selector
-unconditionally together with the other defaults.
-
---- a/dev/peach.pas
-+++ b/dev/peach.pas
-@@ -23443,7 +23443,10 @@
- forceconvert:=0;
- nativedrag:=1;
- autosync:=1;
--sys7zlin:=0;
-+sys7zlin:=HSYSBIN;
-+FormPeach.LabelSysBin.enabled:=false;
-+FormPeach.ComboBoxSysbin.enabled:=false;
-+FormPeach.ComboBoxSysbin.ItemIndex:=HSYSBIN;
- ignorepathdd:=0;
- level_brotli:=3;
- level_rar:=3;
