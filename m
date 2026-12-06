From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] juce: discover font directories via Fontconfig
Date: Sun, 06 Dec 2026 11:21:57 +0000
Message-ID: <598283.patch.f7e013927038@nixpkgs.nixlore.dev>
In-Reply-To: <598283@nixpkgs.nixlore.dev>
References: <598283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598283/commits/f7e013927038e40c5dd4797bea63df4a348ddf9f
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Orchestrator Neon)
---
 .../ju/juce/fontconfig-font-dirs.patch        | 29 +++++++++++++++++++
 pkgs/by-name/ju/juce/package.nix              |  4 +++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ju/juce/fontconfig-font-dirs.patch

diff --git a/pkgs/by-name/ju/juce/fontconfig-font-dirs.patch b/pkgs/by-name/ju/juce/fontconfig-font-dirs.patch
new file mode 100644
index 000000000000..40c20635dfcc
--- /dev/null
+++ b/pkgs/by-name/ju/juce/fontconfig-font-dirs.patch
@@ -0,0 +1,29 @@
+--- a/modules/juce_graphics/native/juce_Fonts_linux.cpp
++++ b/modules/juce_graphics/native/juce_Fonts_linux.cpp
+@@ -56,6 +56,26 @@
+     fontDirs.addTokens (String (CharPointer_UTF8 (getenv ("JUCE_FONT_PATH"))), ";,", "");
+     fontDirs.removeEmptyStrings (true);
+ 
++   #if JUCE_USE_FONTCONFIG
++    if (fontDirs.isEmpty())
++    {
++        using FcStrListPtr = std::unique_ptr<FcStrList, FunctionPointerDestructor<FcStrListDone>>;
++
++        if (const auto fcConfig = FcConfigPtr { FcInitLoadConfig() })
++        {
++            if (const auto dirs = FcStrListPtr { FcConfigGetFontDirs (fcConfig.get()) })
++            {
++                FcStrListFirst (dirs.get());
++
++                while (const auto* dir = FcStrListNext (dirs.get()))
++                    fontDirs.add (String { CharPointer_UTF8 { unalignedPointerCast<const char*> (dir) } });
++            }
++        }
++
++        fontDirs.removeEmptyStrings (true);
++    }
++   #endif
++
+     if (fontDirs.isEmpty())
+     {
+         if (auto fontsInfo = findFontsConfFile())
diff --git a/pkgs/by-name/ju/juce/package.nix b/pkgs/by-name/ju/juce/package.nix
index f9103f3e7dfc..1e5ce0513dd5 100644
--- a/pkgs/by-name/ju/juce/package.nix
+++ b/pkgs/by-name/ju/juce/package.nix
@@ -58,6 +58,10 @@ stdenv.mkDerivation (finalAttrs: {
     # for Juce 8.0.4.
     ./juce-8.0.4-cmake_install.patch
     ./cmake_extras_projucer_only.patch
+    # JUCE's manual XML parser for /etc/fonts/fonts.conf does not follow
+    # <include> directives, missing NixOS font directories in /etc/fonts/conf.d.
+    # Query Fontconfig directly when JUCE_USE_FONTCONFIG is enabled.
+    ./fontconfig-font-dirs.patch
   ];
 
   nativeBuildInputs = [
