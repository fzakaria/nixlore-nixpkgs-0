From: "thomX75" <155175728+thomX75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doublecmd: look up icon themes and MIME types in XDG_DATA_DIRS
Date: Mon, 23 Nov 2026 21:03:38 +0000
Message-ID: <592261.patch.92307e1f3006@nixpkgs.nixlore.dev>
In-Reply-To: <592261@nixpkgs.nixlore.dev>
References: <592261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592261/commits/92307e1f3006d9dbaa787e6532bb7f9f6f202199
X-GitHub-Login: thomX75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Double Commander hardcodes /usr/share/icons, /usr/share/pixmaps and /usr/share/mime, which do not exist on NixOS, so the icon theme is not found and it falls back to its own theme (and, as reported in #277556, shows question marks for known file types). Use the XDG data directories (XDG_DATA_DIRS), which Double Commander already uses elsewhere through GetSystemDataDirs.

Partially addresses #277556. Based on an idea from a patch proposed there by @harvii.

Assisted-by: Claude (claude.ai) Sonnet 5.5
---
 pkgs/by-name/do/doublecmd/package.nix         |  3 +
 pkgs/by-name/do/doublecmd/xdg-data-dirs.patch | 77 +++++++++++++++++++
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/do/doublecmd/xdg-data-dirs.patch

diff --git a/pkgs/by-name/do/doublecmd/package.nix b/pkgs/by-name/do/doublecmd/package.nix
index 3661fcb44f97..2cef14071e97 100644
--- a/pkgs/by-name/do/doublecmd/package.nix
+++ b/pkgs/by-name/do/doublecmd/package.nix
@@ -30,6 +30,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-pl/0YmZxPZfb+nubzig9DmyGonvnitVPr5f4n8ll3Bs=";
   };
 
+  # Look up icon themes and MIME globs in XDG_DATA_DIRS instead of hardcoded /usr/share
+  patches = lib.optionals stdenv.hostPlatform.isLinux [ ./xdg-data-dirs.patch ];
+
   nativeBuildInputs = [
     fpc
     getopt
diff --git a/pkgs/by-name/do/doublecmd/xdg-data-dirs.patch b/pkgs/by-name/do/doublecmd/xdg-data-dirs.patch
new file mode 100644
index 000000000000..288c6337af2c
--- /dev/null
+++ b/pkgs/by-name/do/doublecmd/xdg-data-dirs.patch
@@ -0,0 +1,77 @@
+diff '--color=auto' -ru a/src/platform/unix/uunixicontheme.pas b/src/platform/unix/uunixicontheme.pas
+--- a/src/platform/unix/uunixicontheme.pas
++++ b/src/platform/unix/uunixicontheme.pas
+@@ -316,22 +316,28 @@
+ procedure InitIconThemesBaseDirList;
+ var
+   Home: String;
+-  I: Integer = 1;
++  I, J: Integer;
++  DataDirs: TDynamicStringArray;
+ begin
+   Home := GetHomeDir;
+-  SetLength(UnixIconThemesBaseDirList, 6);
++  DataDirs := GetSystemDataDirs;
++  SetLength(UnixIconThemesBaseDirList, 3 + Length(DataDirs) * 2);
+   UnixIconThemesBaseDirList[0] := Home + '/.icons';
+   UnixIconThemesBaseDirList[1] := Home + '/.local/share/icons';
++  J := 2;
+   if DesktopEnv = DE_KDE then
+   begin
+-    I:= 2;
+-    SetLength(UnixIconThemesBaseDirList, 7);
+-    UnixIconThemesBaseDirList[2] := Home + '/.kde/share/icons';
++    UnixIconThemesBaseDirList[J] := Home + '/.kde/share/icons';
++    Inc(J);
+   end;
+-  UnixIconThemesBaseDirList[I + 1] := '/usr/local/share/icons';
+-  UnixIconThemesBaseDirList[I + 2] := '/usr/local/share/pixmaps';
+-  UnixIconThemesBaseDirList[I + 3] := '/usr/share/icons';
+-  UnixIconThemesBaseDirList[I + 4] := '/usr/share/pixmaps';
++  for I := 0 to High(DataDirs) do
++  begin
++    if DataDirs[I] = '' then Continue;
++    UnixIconThemesBaseDirList[J] := IncludeTrailingPathDelimiter(DataDirs[I]) + 'icons';
++    UnixIconThemesBaseDirList[J + 1] := IncludeTrailingPathDelimiter(DataDirs[I]) + 'pixmaps';
++    Inc(J, 2);
++  end;
++  SetLength(UnixIconThemesBaseDirList, J);
+ end;
+ 
+ initialization
+diff '--color=auto' -ru a/src/platform/upixmapmanager.pas b/src/platform/upixmapmanager.pas
+--- a/src/platform/upixmapmanager.pas
++++ b/src/platform/upixmapmanager.pas
+@@ -922,7 +922,7 @@
+   node: THTDataNode = nil;
+   cache: TFileStreamEx = nil;
+   EntriesCount, IconsCount: Cardinal;
+-  GlobalMime: String = '/usr/share/mime/';
++  DataDirs: TDynamicStringArray;
+   sMimeType, sMimeIconName, sExtension: String;
+ 
+   procedure LoadGlobs(const APath: String);
+@@ -1023,8 +1023,11 @@
+ begin
+   LocalMime:= IncludeTrailingBackslash(GetUserDataDir) + 'mime/';
+ 
+-  mTime:= Max(mbFileAge(LocalMime + mime_globs),
+-              mbFileAge(GlobalMime + mime_globs));
++  DataDirs:= GetSystemDataDirs;
++
++  mTime:= mbFileAge(LocalMime + mime_globs);
++  for I:= 0 to High(DataDirs) do
++    mTime:= Max(mTime, mbFileAge(IncludeTrailingBackslash(DataDirs[I]) + 'mime/' + mime_globs));
+ 
+   // Try to load from cache.
+   if (mbFileAge(gpCfgDir + pixmaps_cache) = mTime) and
+@@ -1065,7 +1068,8 @@
+ 
+   EntriesCount := 0;
+   LoadGlobs(LocalMime);
+-  LoadGlobs(GlobalMime);
++  for I:= 0 to High(DataDirs) do
++    LoadGlobs(IncludeTrailingBackslash(DataDirs[I]) + 'mime/');
+ 
+   // save to cache
+   if EntriesCount > 0 then
