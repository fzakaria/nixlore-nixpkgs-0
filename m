From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helion: init at 1.1.0.0
Date: Sun, 11 Oct 2026 16:14:37 +0000
Message-ID: <554503.r5483998736@nixpkgs.nixlore.dev>
In-Reply-To: <554503@nixpkgs.nixlore.dev>
References: <554503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554503#pullrequestreview-5483998736
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Darwin support with a one line patch so the app bundle works as expected (builds on aarch64-darwin), please test it on linux:

Diff against a7e23717
```diff
diff --git a/pkgs/by-name/he/helion/fix-root-working-directory.patch b/pkgs/by-name/he/helion/fix-root-working-directory.patch
new file mode 100644
index 000000000000..9bd346c1db0e
--- /dev/null
+++ b/pkgs/by-name/he/helion/fix-root-working-directory.patch
@@ -0,0 +1,17 @@
+Fix a crash when the working directory is the filesystem root, as it is
+when launched from an app bundle on macOS.
+
+Trimming every trailing separator turned "/" into an empty string, which
+Path.GetFullPath rejects.
+
+--- a/Core/Util/PathsManager.cs
++++ b/Core/Util/PathsManager.cs
+@@ -133,7 +133,7 @@
+     /// <summary>
+     /// Converts relative to absolute paths if needed, and removes any trailing directory separators.
+     /// </summary>
+-    private static string StandardizePath(string path) => Path.GetFullPath(path).TrimEnd(Path.DirectorySeparatorChar);
++    private static string StandardizePath(string path) => Path.TrimEndingDirectorySeparator(Path.GetFullPath(path));
+ 
+     /// <summary>
+     /// Builds a folder search list for WADs and other archives:
diff --git a/pkgs/by-name/he/helion/package.nix b/pkgs/by-name/he/helion/package.nix
index c42a8cd1902f..a567401519ee 100644
--- a/pkgs/by-name/he/helion/package.nix
+++ b/pkgs/by-name/he/helion/package.nix
@@ -6,6 +6,8 @@
   dotnetCorePackages,
   alsa-lib,
   clang,
+  darwin,
+  desktopToDarwinBundle,
   glib,
   libdecor,
   libGL,
@@ -22,6 +24,7 @@
   libxrender,
   libxxf86vm,
   pipewire,
+  swift,
   udev,
   wayland,
   zlib,
@@ -53,7 +56,25 @@ buildDotnetModule (finalAttrs: {
     "-p:SourceRevisionId=${finalAttrs.version}"
   ];
 
-  nativeBuildInputs = [ clang ];
+  patches = [
+    # Fix crash when the working directory is /, as in a darwin app bundle
+    ./fix-root-working-directory.patch
+  ];
+
+  # Upstream links ZMusic's dependencies as static archives from Homebrew
+  # on darwin. Link the direct ones dynamically, like on linux.
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace Client/Client.csproj \
+      --replace-fail /opt/homebrew/opt/glib/lib/libglib-2.0.a -lglib-2.0 \
+      --replace-fail /opt/homebrew/opt/mpg123/lib/libmpg123.a -lmpg123 \
+      --replace-fail /opt/homebrew/opt/libsndfile/lib/libsndfile.a -lsndfile
+    sed -i '\#/opt/homebrew/#d' Client/Client.csproj
+  '';
+
+  nativeBuildInputs = [
+    clang
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ desktopToDarwinBundle ];
 
   buildInputs = [
     glib
@@ -61,7 +82,12 @@ buildDotnetModule (finalAttrs: {
     libsndfile
     zlib
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ];
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ]
+  # Required by the NativeAOT runtime on darwin
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    swift
+    darwin.ICU
+  ];
 
   runtimeDeps = lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
@@ -112,7 +138,10 @@ buildDotnetModule (finalAttrs: {
       fromSource
       binaryNativeCode
     ];
-    maintainers = with lib.maintainers; [ keenanweaver ];
+    maintainers = with lib.maintainers; [
+      iedame
+      keenanweaver
+    ];
     platforms = [
       "x86_64-linux"
       "aarch64-darwin"
```
