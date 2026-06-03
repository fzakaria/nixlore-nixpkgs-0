From: "ranidspace" <dev@ranid.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ryubing: refactor dependencies
Date: Wed, 03 Jun 2026 19:34:16 +0000
Message-ID: <527708.patch.ee0b85818606@nixpkgs.nixlore.dev>
In-Reply-To: <527708@nixpkgs.nixlore.dev>
References: <527708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527708/commits/ee0b85818606152545e8950457485236d3923734
X-GitHub-Login: ranidspace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package would bring in quite a few dependencies which weren't needed
or weren't used due to upstream vendoring in its dependencies.

Notably SDL2 being included caused issues with detecting audio servers,
causing sndio and PulseAudio needing to be included as dependencies. It
now uses the system SDL which properly detects the sound server.
---
 pkgs/by-name/ry/ryubing/package.nix           | 39 +++++++++----------
 .../remove-dependency-nuget-pkgs.patch        | 14 +++++++
 .../ry/ryubing/remove-unused-glfw.patch       | 12 ++++++
 .../ryubing/remove-vendored-libsoundio.patch  | 24 ++++++++++++
 4 files changed, 68 insertions(+), 21 deletions(-)
 create mode 100644 pkgs/by-name/ry/ryubing/remove-dependency-nuget-pkgs.patch
 create mode 100644 pkgs/by-name/ry/ryubing/remove-unused-glfw.patch
 create mode 100644 pkgs/by-name/ry/ryubing/remove-vendored-libsoundio.patch

diff --git a/pkgs/by-name/ry/ryubing/package.nix b/pkgs/by-name/ry/ryubing/package.nix
index 4551d4c6ffcc..9d073add997e 100644
--- a/pkgs/by-name/ry/ryubing/package.nix
+++ b/pkgs/by-name/ry/ryubing/package.nix
@@ -6,16 +6,12 @@
   dotnetCorePackages,
   fetchFromForgejo,
   libx11,
-  libgdiplus,
   moltenvk,
-  ffmpeg,
+  ffmpeg_6,
   openal,
   libsoundio,
-  sndio,
   stdenv,
-  pulseaudio,
   vulkan-loader,
-  glew,
   libGL,
   libice,
   libsm,
@@ -25,7 +21,6 @@
   libxrandr,
   udev,
   SDL2,
-  SDL2_mixer,
   gtk3,
   wrapGAppsHook3,
 }:
@@ -42,6 +37,15 @@ buildDotnetModule rec {
     hash = "sha256-LhQaXxmj5HIgfmrsDN8GhhVXlXHpDO2Q8JtNLaCq0mk=";
   };
 
+  patches = [
+    # Includes a few packages which only vendor deps
+    ./remove-dependency-nuget-pkgs.patch
+    # libsoundio is handled differently, and may be removed in the future
+    ./remove-vendored-libsoundio.patch
+    # Vendored glfw is unused
+    ./remove-unused-glfw.patch
+  ];
+
   nativeBuildInputs =
     lib.optional stdenv.hostPlatform.isLinux wrapGAppsHook3
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
@@ -58,16 +62,11 @@ buildDotnetModule rec {
 
   runtimeDeps = [
     libx11
-    libgdiplus
-    SDL2_mixer
     openal
-    libsoundio
-    sndio
     vulkan-loader
-    ffmpeg
+    libGL
 
     # Avalonia UI
-    glew
     libice
     libsm
     libxcursor
@@ -76,13 +75,13 @@ buildDotnetModule rec {
     libxrandr
     gtk3
 
-    # Headless executable
-    libGL
+    # Devendoring
     SDL2
+    ffmpeg_6
+    libsoundio
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     udev
-    pulseaudio
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin moltenvk;
 
@@ -105,13 +104,10 @@ buildDotnetModule rec {
     "--set SDL_VIDEODRIVER x11"
   ];
 
-  preInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
-    # workaround for https://github.com/Ryujinx/Ryujinx/issues/2349
-    mkdir -p $out/lib/sndio-6
-    ln -s ${sndio}/lib/libsndio.so $out/lib/sndio-6/libsndio.so.6
-  '';
+  # Remove vendored SDL.
+  preFixup = "rm $out/lib/${pname}/libSDL2.*";
 
-  preFixup = ''
+  postFixup = ''
     ${lib.optionalString stdenv.hostPlatform.isLinux ''
       mkdir -p $out/share/{applications,icons/hicolor/scalable/apps,mime/packages}
 
@@ -149,6 +145,7 @@ buildDotnetModule rec {
       jk
       artemist
       willow
+      ranidspace
     ];
     platforms = [
       "x86_64-linux"
diff --git a/pkgs/by-name/ry/ryubing/remove-dependency-nuget-pkgs.patch b/pkgs/by-name/ry/ryubing/remove-dependency-nuget-pkgs.patch
new file mode 100644
index 000000000000..1a0244cdfa69
--- /dev/null
+++ b/pkgs/by-name/ry/ryubing/remove-dependency-nuget-pkgs.patch
@@ -0,0 +1,14 @@
+diff --git a/src/Ryujinx/Ryujinx.csproj b/src/Ryujinx/Ryujinx.csproj
+index 480d14781..dac8ff111 100644
+--- a/src/Ryujinx/Ryujinx.csproj
++++ b/src/Ryujinx/Ryujinx.csproj
+@@ -62,9 +62,6 @@
+     <PackageReference Include="Projektanker.Icons.Avalonia.FontAwesome" />
+     <PackageReference Include="Projektanker.Icons.Avalonia.MaterialDesign" />
+     <PackageReference Include="OpenTK.Core" />
+-    <PackageReference Include="Ryujinx.Audio.OpenAL.Dependencies" Condition="'$(RuntimeIdentifier)' != 'linux-x64' AND '$(RuntimeIdentifier)' != 'linux-arm64' AND '$(RuntimeIdentifier)' != 'osx-x64' AND '$(RuntimeIdentifier)' != 'osx-arm64'" />
+-    <PackageReference Include="Ryujinx.Graphics.Nvdec.Dependencies.AllArch" />
+-    <PackageReference Include="Ryujinx.Graphics.Vulkan.Dependencies.MoltenVK" Condition="'$(RuntimeIdentifier)' != 'linux-x64' AND '$(RuntimeIdentifier)' != 'linux-arm64' AND '$(RuntimeIdentifier)' != 'win-x64' AND '$(RuntimeIdentifier)' != 'win-arm64'" />
+     <PackageReference Include="Ryujinx.UpdateClient" />
+     <PackageReference Include="Ryujinx.Systems.Update.Common" />
+     <PackageReference Include="securifybv.ShellLink" />
diff --git a/pkgs/by-name/ry/ryubing/remove-unused-glfw.patch b/pkgs/by-name/ry/ryubing/remove-unused-glfw.patch
new file mode 100644
index 000000000000..96057a142c42
--- /dev/null
+++ b/pkgs/by-name/ry/ryubing/remove-unused-glfw.patch
@@ -0,0 +1,12 @@
+diff --git a/src/Ryujinx.Graphics.Vulkan/Ryujinx.Graphics.Vulkan.csproj b/src/Ryujinx.Graphics.Vulkan/Ryujinx.Graphics.Vulkan.csproj
+index 5481e57f2..867f5a2b1 100644
+--- a/src/Ryujinx.Graphics.Vulkan/Ryujinx.Graphics.Vulkan.csproj
++++ b/src/Ryujinx.Graphics.Vulkan/Ryujinx.Graphics.Vulkan.csproj
+@@ -51,7 +51,6 @@
+   </ItemGroup>
+ 
+   <ItemGroup>
+-    <PackageReference Include="OpenTK.Windowing.GraphicsLibraryFramework" />
+     <PackageReference Include="shaderc.net" />
+     <PackageReference Include="Silk.NET.Vulkan" />
+     <PackageReference Include="Silk.NET.Vulkan.Extensions.EXT" />
diff --git a/pkgs/by-name/ry/ryubing/remove-vendored-libsoundio.patch b/pkgs/by-name/ry/ryubing/remove-vendored-libsoundio.patch
new file mode 100644
index 000000000000..b4159701936d
--- /dev/null
+++ b/pkgs/by-name/ry/ryubing/remove-vendored-libsoundio.patch
@@ -0,0 +1,24 @@
+diff --git a/src/Ryujinx.Audio.Backends.SoundIo/Ryujinx.Audio.Backends.SoundIo.csproj b/src/Ryujinx.Audio.Backends.SoundIo/Ryujinx.Audio.Backends.SoundIo.csproj
+index 911401338..ec56f0f52 100644
+--- a/src/Ryujinx.Audio.Backends.SoundIo/Ryujinx.Audio.Backends.SoundIo.csproj
++++ b/src/Ryujinx.Audio.Backends.SoundIo/Ryujinx.Audio.Backends.SoundIo.csproj
+@@ -10,19 +10,5 @@
+     <ProjectReference Include="..\Ryujinx.Audio\Ryujinx.Audio.csproj" />
+   </ItemGroup>
+ 
+-  <ItemGroup>
+-    <ContentWithTargetPath Include="Native\libsoundio\libs\libsoundio.dll" Condition="'$(RuntimeIdentifier)' != 'linux-x64' AND '$(RuntimeIdentifier)' != 'linux-arm64' AND '$(RuntimeIdentifier)' != 'osx-x64' AND '$(RuntimeIdentifier)' != 'osx-arm64'">
+-      <CopyToOutputDirectory>PreserveNewest</CopyToOutputDirectory>
+-      <TargetPath>libsoundio.dll</TargetPath>
+-    </ContentWithTargetPath>
+-    <ContentWithTargetPath Include="Native\libsoundio\libs\libsoundio.dylib" Condition="'$(RuntimeIdentifier)' != 'linux-x64' AND '$(RuntimeIdentifier)' != 'linux-arm64' AND '$(RuntimeIdentifier)' != 'win-x64' AND '$(RuntimeIdentifier)' != 'win-arm64'">
+-      <CopyToOutputDirectory>PreserveNewest</CopyToOutputDirectory>
+-      <TargetPath>libsoundio.dylib</TargetPath>
+-    </ContentWithTargetPath>
+-    <ContentWithTargetPath Include="Native\libsoundio\libs\libsoundio.so" Condition="'$(RuntimeIdentifier)' != 'win-x64' AND '$(RuntimeIdentifier)' != 'win-arm64' AND '$(RuntimeIdentifier)' != 'osx-x64' AND '$(RuntimeIdentifier)' != 'osx-arm64' AND '$(RuntimeIdentifier)' != 'linux-arm64'">
+-      <CopyToOutputDirectory>PreserveNewest</CopyToOutputDirectory>
+-      <TargetPath>libsoundio.so</TargetPath>
+-    </ContentWithTargetPath>
+-  </ItemGroup>
+ 
+ </Project>
