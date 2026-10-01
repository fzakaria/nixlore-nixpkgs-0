From: "fqidz" <faidz.arante@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] subtitleedit: 5.1.0 -> 5.2.0
Date: Thu, 01 Oct 2026 06:27:28 +0000
Message-ID: <568903.patch.a86af52213fa@nixpkgs.nixlore.dev>
In-Reply-To: <568903@nixpkgs.nixlore.dev>
References: <568903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568903/commits/a86af52213fad7d9110158e0249935cac0f3b38e
X-GitHub-Login: fqidz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes mpv video preview

Co-authored-by: pancaek <20342389+pancaek@users.noreply.github.com>
---
 pkgs/by-name/su/subtitleedit/deps.json   | 90 ++++++++----------------
 pkgs/by-name/su/subtitleedit/package.nix | 69 ++++++++----------
 2 files changed, 59 insertions(+), 100 deletions(-)

diff --git a/pkgs/by-name/su/subtitleedit/deps.json b/pkgs/by-name/su/subtitleedit/deps.json
index 12fd968f8cc1..82d86efb9630 100644
--- a/pkgs/by-name/su/subtitleedit/deps.json
+++ b/pkgs/by-name/su/subtitleedit/deps.json
@@ -1,93 +1,78 @@
 [
   {
     "pname": "Avalonia",
-    "version": "12.1.0",
-    "hash": "sha256-G824thlSx6grixZdFX0yonwGXQYequFLwFAyhEyuPzk="
+    "version": "12.1.2",
+    "hash": "sha256-mZh0FMY6w5kzRqhKhSAG35Y/+Dn5bRQFV+4x+IUNsI8="
   },
   {
     "pname": "Avalonia.Angle.Windows.Natives",
     "version": "2.1.27548.20260419",
     "hash": "sha256-dtZ5AQl+kXPRVe/EwrfSyOMSLywuBBUCjrDIhHijhvk="
   },
-  {
-    "pname": "Avalonia.AvaloniaEdit",
-    "version": "12.0.0",
-    "hash": "sha256-DDopKuyhufekxFDxV39vqjQSbldUKRTHiXTZ4woe2eE="
-  },
   {
     "pname": "Avalonia.BuildServices",
     "version": "11.3.2",
     "hash": "sha256-6wx06tjSKWQOlX2czdp6Wh0nuwVapx5qf/s8Qj5we40="
   },
-  {
-    "pname": "Avalonia.Controls.DataGrid",
-    "version": "12.1.0",
-    "hash": "sha256-ivrjda3meZJMpoCglss5cYXxeldsR8li76tILwNQO/g="
-  },
   {
     "pname": "Avalonia.Desktop",
-    "version": "12.1.0",
-    "hash": "sha256-bKqjBBIqTmFJ6qX4HHzHUM0B8qWOL6bQWX+FSkDEHI0="
+    "version": "12.1.2",
+    "hash": "sha256-wsNZFYW6jH9D8fx54xwAEsbpjqGsxzwbGlj+MVf2ZHo="
   },
   {
     "pname": "Avalonia.Fonts.Inter",
-    "version": "12.1.0",
-    "hash": "sha256-YftgXpcYGWL6oZT9EBh2R+PQGQjTEuIXLzpySJST1xg="
+    "version": "12.1.2",
+    "hash": "sha256-Arv2YbLBb7mDoeiTPk5KukrmThsTj/KvxfEcfH0D0Kg="
   },
   {
     "pname": "Avalonia.FreeDesktop",
-    "version": "12.1.0",
-    "hash": "sha256-ba4NDAxe4kp8TooGwws1HekMdF9MBezHbsYZb2Agjt4="
+    "version": "12.1.2",
+    "hash": "sha256-Esxo2rYv/MSVmdWqY5nu1Vd4YcAr87mg4o56maQaaSs="
   },
   {
     "pname": "Avalonia.FreeDesktop.AtSpi",
-    "version": "12.1.0",
-    "hash": "sha256-3CVUOuKLXjTvcEYozutyX/gLmjM5TsE69pSKM1CBaqE="
+    "version": "12.1.2",
+    "hash": "sha256-XMWyVgn3S5x9Z0fzffD2lSQvhJKMCjLDUlFizUqp4aQ="
   },
   {
     "pname": "Avalonia.HarfBuzz",
-    "version": "12.1.0",
-    "hash": "sha256-0uxtp+KmAFQz78Szvxa4hwo/vLNSkdgvcCynpaSeCjQ="
+    "version": "12.1.2",
+    "hash": "sha256-M2+qSEJk3MncUvFQmA5I5S+Vjf7o5aHnpgXqbbrVT2s="
   },
   {
     "pname": "Avalonia.Markup.Declarative",
-    "version": "12.1.0",
-    "hash": "sha256-bq7BylebrrSo+6Y7KoQYm4swnv59hAdnxiLSS5oPmhY="
+    "version": "12.1.1",
+    "hash": "sha256-w+Wa7LErfIhJ59dFO1S0Ius6EW6giH9aeSW59pHNP2c="
   },
   {
     "pname": "Avalonia.Native",
-    "version": "12.1.0",
-    "hash": "sha256-fshmU1Px5n8nRGmKKevLi0zPgyZJSNF3N0bqdiYQFPg="
+    "version": "12.1.2",
+    "hash": "sha256-46paePGddiQlQqvy6fg/QLmlKaV6B1tDbckd/pRYWMk="
   },
   {
     "pname": "Avalonia.Remote.Protocol",
-    "version": "12.1.0",
-    "hash": "sha256-PXrrCyFLIdrcEnNUz2ZzjFjs65hVaxEm5h/ux8tOo0k="
+    "version": "12.1.2",
+    "hash": "sha256-IPuepoUzVR+llgU9CInvkrTYW00CVHdzewzE6QYcZV0="
   },
   {
     "pname": "Avalonia.Skia",
-    "version": "12.1.0",
-    "hash": "sha256-6f/isIqnWUCEeWlfooN32tkbi78DKdBBuTka70br9U4="
+    "version": "12.1.2",
+    "hash": "sha256-K4vnkvwFFGdbPKzpfD+MCKbY3fmmCMroSzJanPVlI0A="
   },
   {
     "pname": "Avalonia.Themes.Fluent",
-    "version": "12.1.0",
-    "hash": "sha256-lvDXmhWLaB20IzRXKdrl6lTEF86nNd9MbZ7FspDK0wc="
+    "version": "12.1.2",
+    "hash": "sha256-wBngLXs5jn3Pk+UWz+uz9ftGPOStpt++NQTHswsvPr8="
   },
   {
     "pname": "Avalonia.Win32",
-    "version": "12.1.0",
-    "hash": "sha256-eU0pezq/1PLB/iDGDt9NWn183uSr29P3Nr58vYsQztM="
+    "version": "12.1.2",
+    "hash": "sha256-vcVvzUkvG7ByiuTKuN0ZhrRZYyW8ynNIdVkHkLUZYII="
   },
   {
     "pname": "Avalonia.X11",
-    "version": "12.1.0",
-    "hash": "sha256-n2QWzUw5UsDtMEHI/MSkbPFucdStdz/1gLDqVR5zW/A="
-  },
-  {
-    "pname": "AvaloniaEdit.TextMate",
-    "version": "12.0.0",
-    "hash": "sha256-LEmuy0CF8zQiChzpv3kLJZMUhRQo4u7/+yu4ls0BkPk="
+    "version": "12.1.2",
+    "hash": "sha256-lu2v/wUT7MGeCood/qfjizTrf8Bq1Nd/wpjcrrdMWOw="
   },
   {
     "pname": "AvaloniaUI.DiagnosticsSupport",
@@ -304,11 +289,6 @@
     "version": "13.0.4",
     "hash": "sha256-8JCB1FdAW681qXP6DFDWvycu1oPyVoxaYgpJ2pUvZSk="
   },
-  {
-    "pname": "Onigwrap",
-    "version": "1.0.10",
-    "hash": "sha256-x1TJeOdANiWDdwgN+GsFznHMgPUnq/6iSN0BlIt0QJM="
-  },
   {
     "pname": "Optris.Icons.Avalonia",
     "version": "12.0.7",
@@ -326,8 +306,8 @@
   },
   {
     "pname": "SharpCompress",
-    "version": "0.50.1",
-    "hash": "sha256-ANjMgwZEExdGQYamVGVfMoaLAEXj5sL4G/LDnfgK0PM="
+    "version": "0.50.4",
+    "hash": "sha256-BFrEiG6q1U/LDpeFzaMSF45xQFefpL69PlI4RWzilws="
   },
   {
     "pname": "SkiaSharp",
@@ -394,16 +374,6 @@
     "version": "2.3.0",
     "hash": "sha256-PD9bVZiPaeC8hNx2D+uDUf701cCaMi2IRi5oPTNN+/w="
   },
-  {
-    "pname": "TextMateSharp",
-    "version": "2.0.3",
-    "hash": "sha256-mYZPeBWt2ek3I7oSRiXcOqcpQMjEbD6wR5CtHIHSLko="
-  },
-  {
-    "pname": "TextMateSharp.Grammars",
-    "version": "2.0.3",
-    "hash": "sha256-DiYxCPBg0jPcdlhduTMlCWOOY9Mc77Qt/aCGEPEgFEQ="
-  },
   {
     "pname": "Tmds.DBus.Protocol",
     "version": "0.94.1",
@@ -411,8 +381,8 @@
   },
   {
     "pname": "UTF.Unknown",
-    "version": "2.6.0",
-    "hash": "sha256-cm3anHxu/tL+xMJ55vDoISmCTJUwIiP+jMFTbl0pR5s="
+    "version": "2.7.0",
+    "hash": "sha256-3O8tLxj+oQSJdj39vvLs1OqMZt5dOfur2Z0l3SW46V0="
   },
   {
     "pname": "WeCantSpell.Hunspell",
diff --git a/pkgs/by-name/su/subtitleedit/package.nix b/pkgs/by-name/su/subtitleedit/package.nix
index 1c7a95dc9d54..5987874ae1ca 100644
--- a/pkgs/by-name/su/subtitleedit/package.nix
+++ b/pkgs/by-name/su/subtitleedit/package.nix
@@ -3,30 +3,28 @@
   buildDotnetModule,
   dotnetCorePackages,
   fetchFromGitHub,
-  makeDesktopItem,
   nix-update-script,
 
-  copyDesktopItems,
-  icoutils,
   makeWrapper,
 
   ffmpeg,
   hunspell,
   libGL,
-  libx11,
+  libxcursor,
   mpv,
+  libvlc,
   tesseract4,
 }:
 
 buildDotnetModule (finalAttrs: {
   pname = "subtitleedit";
-  version = "5.1.0";
+  version = "5.2.0";
 
   src = fetchFromGitHub {
     owner = "SubtitleEdit";
     repo = "subtitleedit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3WwRXD1JhZisJ/1sOF91PvrklfjCiI2Ena4i8AdLcm0=";
+    hash = "sha256-OuCaHSk/wMx3kwQY5J9S2dQcy87KfvG+nuKGCJZpiCk=";
   };
 
   projectFile = "src/ui/UI.csproj";
@@ -36,51 +34,42 @@ buildDotnetModule (finalAttrs: {
 
   executables = [ "SubtitleEdit" ];
 
-  nativeBuildInputs = [
-    copyDesktopItems
-    icoutils
-    makeWrapper
-  ];
+  nativeBuildInputs = [ makeWrapper ];
 
   runtimeDeps = [
-    libGL
-    libx11
+    ffmpeg
     hunspell
     mpv
+    libvlc
     tesseract4
+    libGL
+    libxcursor
   ];
 
-  runtimePathDeps = [
-    ffmpeg
-    hunspell
-    tesseract4
-  ];
+  patchPhase = ''
+    # fix video player because the lib directory paths they use to find mpv are hard-coded
+    substituteInPlace src/ui/Logic/VideoPlayers/LibMpvDynamic/LibMpvDynamicPlayer.cs \
+      --replace-fail '"/usr/local/lib",' '"${mpv}/lib",'
 
-  desktopItems = [
-    (makeDesktopItem {
-      name = finalAttrs.pname;
-      desktopName = "Subtitle Edit";
-      exec = "subtitleedit";
-      icon = "subtitleedit";
-      comment = finalAttrs.meta.description;
-      categories = [ "AudioVideo" ];
-    })
-  ];
+    substituteInPlace src/ui/Logic/VideoPlayers/LibVlcDynamic/LibVlcDynamicPlayer.cs \
+      --replace-fail '"/usr/local/lib",' '"${libvlc}/lib",'
+  '';
+
+  preFixup = ''
+    install -Dm644 installer/flatpak/dk.nikse.subtitleedit.desktop $out/share/applications/dk.nikse.subtitleedit.desktop
+    install -Dm644 installer/flatpak/dk.nikse.subtitleedit.metainfo.xml $out/share/metainfo/dk.nikse.subtitleedit.metainfo.xml
+    install -Dm644 src/ui/Assets/SE.png $out/share/icons/hicolor/256x256/apps/dk.nikse.subtitleedit.png
+  '';
 
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "Subtitle editor";
-    longDescription = ''
-      With Subtitle Edit you can easily adjust a subtitle if it is out of sync with
-      the video in several different ways. You can also use it for making
-      new subtitles from scratch (using the time-line /waveform/spectrogram)
-      or for translating subtitles.
-    '';
-    homepage = "https://nikse.dk/subtitleedit";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.all;
-    sourceProvenance = with lib.sourceTypes; [ fromSource ];
-    maintainers = [ ];
+    description = "Free, open-source editor for video subtitles";
+    homepage = "https://subtitleedit.github.io/subtitleedit/";
+    license = lib.licenses.mit;
+    platforms = finalAttrs.dotnet-runtime.meta.platforms;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ fqidz ];
+    mainProgram = "SubtitleEdit";
   };
 })
