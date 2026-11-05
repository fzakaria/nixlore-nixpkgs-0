From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uabea: init at 8
Date: Thu, 05 Nov 2026 04:38:30 +0000
Message-ID: <583463.patch.4775e7abe89c@nixpkgs.nixlore.dev>
In-Reply-To: <583463@nixpkgs.nixlore.dev>
References: <583463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583463/commits/4775e7abe89ce2e52494542a16cf22e671ec4c68
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/by-name/ua/uabea/config-directory.patch  |  31 +++
 pkgs/by-name/ua/uabea/deps.json               | 252 ++++++++++++++++++
 pkgs/by-name/ua/uabea/package.nix             | 143 ++++++++++
 .../ua/uabea/security-dependencies.patch      |  62 +++++
 4 files changed, 488 insertions(+)
 create mode 100644 pkgs/by-name/ua/uabea/config-directory.patch
 create mode 100644 pkgs/by-name/ua/uabea/deps.json
 create mode 100644 pkgs/by-name/ua/uabea/package.nix
 create mode 100644 pkgs/by-name/ua/uabea/security-dependencies.patch

diff --git a/pkgs/by-name/ua/uabea/config-directory.patch b/pkgs/by-name/ua/uabea/config-directory.patch
new file mode 100644
index 000000000000..d676e4acd19e
--- /dev/null
+++ b/pkgs/by-name/ua/uabea/config-directory.patch
@@ -0,0 +1,31 @@
+diff --git a/UABEAvalonia/Config/ConfigurationManager.cs b/UABEAvalonia/Config/ConfigurationManager.cs
+--- a/UABEAvalonia/Config/ConfigurationManager.cs
++++ b/UABEAvalonia/Config/ConfigurationManager.cs
+@@ -7,10 +7,14 @@ namespace UABEAvalonia
+     public static class ConfigurationManager
+     {
+         public const string CONFIG_FILENAME = "config.json";
++        private static readonly string ConfigDirectory = Path.Combine(
++            Environment.GetFolderPath(Environment.SpecialFolder.ApplicationData,
++                Environment.SpecialFolderOption.DoNotVerify), "UABEA");
++        private static readonly string ConfigPath = Path.Combine(ConfigDirectory, CONFIG_FILENAME);
+         public static ConfigurationSettings Settings { get; }
+         static ConfigurationManager()
+         {
+-            string configPath = Path.Combine(AppDomain.CurrentDomain.BaseDirectory, CONFIG_FILENAME);
++            string configPath = ConfigPath;
+             if (!File.Exists(configPath))
+             {
+                 Settings = new ConfigurationSettings()
+@@ -28,9 +32,10 @@ namespace UABEAvalonia
+ 
+         public static void SaveConfig()
+         {
+-            string configPath = Path.Combine(AppDomain.CurrentDomain.BaseDirectory, CONFIG_FILENAME);
++            string configPath = ConfigPath;
+             if (Settings != null) // ConfigLoaded
+             {
++                Directory.CreateDirectory(ConfigDirectory);
+                 string configText = JsonConvert.SerializeObject(Settings);
+                 File.WriteAllText(configPath, configText);
+             }
diff --git a/pkgs/by-name/ua/uabea/deps.json b/pkgs/by-name/ua/uabea/deps.json
new file mode 100644
index 000000000000..8aec193561d4
--- /dev/null
+++ b/pkgs/by-name/ua/uabea/deps.json
@@ -0,0 +1,252 @@
+[
+  {
+    "pname": "AssetRipper.TextureDecoder",
+    "version": "1.2.0",
+    "hash": "sha256-y39PgoQeUmNREL8CaUuHFGf5Y7okdDgzdafz/zY5nqA="
+  },
+  {
+    "pname": "Avalonia",
+    "version": "11.0.1",
+    "hash": "sha256-6jcOZgnypiJqB2/1tCakXRTLxpEzLLjOaRUsKmaHY8k="
+  },
+  {
+    "pname": "Avalonia.Angle.Windows.Natives",
+    "version": "2.1.0.2023020321",
+    "hash": "sha256-TWop9cvak6cMv2vrA/GlpuYBxS8Fuj5UmupGIV7Q5Ks="
+  },
+  {
+    "pname": "Avalonia.AvaloniaEdit",
+    "version": "11.0.1",
+    "hash": "sha256-0diM6ptDgNr4/RAJASOBWeUifoPxblAVrj0woG75IaU="
+  },
+  {
+    "pname": "Avalonia.BuildServices",
+    "version": "0.0.28",
+    "hash": "sha256-7NQWQl3xrBDOXhGihCkt5DIrws48KyDGon/7+gPzMDU="
+  },
+  {
+    "pname": "Avalonia.Controls.ColorPicker",
+    "version": "11.0.1",
+    "hash": "sha256-m/rR0gl+UdCmWeyQia6Sd4rDYKBwGnenXnf+oRcOS0M="
+  },
+  {
+    "pname": "Avalonia.Controls.DataGrid",
+    "version": "11.0.1",
+    "hash": "sha256-0kHQ6R9b5/mDkx6KMU/pUNWZQhfHxFr3U9XGuwMfQuA="
+  },
+  {
+    "pname": "Avalonia.Desktop",
+    "version": "11.0.1",
+    "hash": "sha256-N1Q6W0VbOIGDA6CRuK97fBemW+2MS2kcHmlsJqZlWpo="
+  },
+  {
+    "pname": "Avalonia.Diagnostics",
+    "version": "11.0.1",
+    "hash": "sha256-llLXlfmNLbXyrbQmcGOZxHipoQi8hqXK+CA9wFdEyx0="
+  },
+  {
+    "pname": "Avalonia.FreeDesktop",
+    "version": "11.0.1",
+    "hash": "sha256-NSO2/g7SfSBybvwaii+tq1n4EKqxKtQ8mAKhwpyKEdc="
+  },
+  {
+    "pname": "Avalonia.Native",
+    "version": "11.0.1",
+    "hash": "sha256-F4BiBszmQx3yhPzkRqEFLxqdJtjziOa+RnhyudyasOs="
+  },
+  {
+    "pname": "Avalonia.Remote.Protocol",
+    "version": "11.0.1",
+    "hash": "sha256-C4n28GJtTZCjyJdEAugu5r6ZtQktDJSnCyPIYaSUa4A="
+  },
+  {
+    "pname": "Avalonia.Skia",
+    "version": "11.0.1",
+    "hash": "sha256-2uUDM/YNsSnArDenU+DK1Y695VAXcwaYe/Ts6Ff4hjs="
+  },
+  {
+    "pname": "Avalonia.Themes.Fluent",
+    "version": "11.0.1",
+    "hash": "sha256-c/D6JHb6dwOmJohmajSs808ndC70kUzi9FImZ2pCtmo="
+  },
+  {
+    "pname": "Avalonia.Themes.Simple",
+    "version": "11.0.1",
+    "hash": "sha256-iBWhCxWLz4GpsniFYsbaV8Io2qdvRs1BokZImH6k+Zs="
+  },
+  {
+    "pname": "Avalonia.Win32",
+    "version": "11.0.1",
+    "hash": "sha256-kXjq/F79UNplnLCkEL3I3mAFW8Z8vH8Slh2ERnsKpEA="
+  },
+  {
+    "pname": "Avalonia.X11",
+    "version": "11.0.1",
+    "hash": "sha256-tJWBNFTZlX4eqM/X1W0O+hZH8vHifZUQBz9tPAIcGk4="
+  },
+  {
+    "pname": "AvaloniaEdit.TextMate",
+    "version": "11.0.1",
+    "hash": "sha256-VPDGjQUB7dA0j2+JdQDG1WX2NPrlpZLQ9vgfHy7mGKg="
+  },
+  {
+    "pname": "Fmod5Sharp",
+    "version": "3.0.1",
+    "hash": "sha256-Od9D7s20ONwuD1V6ZUCKkCyLR57pX8GRDuDs5oZzc+I="
+  },
+  {
+    "pname": "HarfBuzzSharp",
+    "version": "14.4.0.100",
+    "hash": "sha256-X8EXWbj8SR3+v8CnkHtdA+bVxEYaCC+Rp8JAoTghCvc="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.Linux",
+    "version": "14.4.0.100",
+    "hash": "sha256-vkn9a4SqH/x/XGUqCsK5Pkcz4GN0w8PJlfrSh8B+1Bk="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.macOS",
+    "version": "14.4.0.100",
+    "hash": "sha256-eHWjHI25QYnzGKknOLnk1dE0FS7yQUdjgr0Pvacd/aQ="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.WebAssembly",
+    "version": "14.4.0.100",
+    "hash": "sha256-eN1ef6cBZb1IwWN+5AyBRZSg/JTvYKB4K8b67x6I4rc="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.Win32",
+    "version": "14.4.0.100",
+    "hash": "sha256-d5GjC6IzfXAB8Q2ZYl8NqrfcJ0lb47Waop3Dt/yaIQg="
+  },
+  {
+    "pname": "IndexRange",
+    "version": "1.0.0",
+    "hash": "sha256-zJvd/IyygDZb7SFq6QyG9urc3GucFoPtG2OK//jZAEM="
+  },
+  {
+    "pname": "IndexRange",
+    "version": "1.0.2",
+    "hash": "sha256-bsoOY0HLG+nsjdeA3XiTOq0NSvXIz/xasFdSMe6svWQ="
+  },
+  {
+    "pname": "MicroCom.Runtime",
+    "version": "0.11.0",
+    "hash": "sha256-VdwpP5fsclvNqJuppaOvwEwv2ofnAI5ZSz2V+UEdLF0="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.Analyzers",
+    "version": "3.0.0",
+    "hash": "sha256-KDbCfsBWSJ5ohEXUKp1s1LX9xA2NPvXE/xVzj68EdC0="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.Common",
+    "version": "3.8.0",
+    "hash": "sha256-3G9vSc/gHH7FWgOySLTut1+eEaf3H66qcPOvNPLOx4o="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.CSharp",
+    "version": "3.8.0",
+    "hash": "sha256-i/r3V/No/VzqmJlWxpGoirvlbJDbBPa/ONZtzYrxuc4="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.CSharp.Scripting",
+    "version": "3.8.0",
+    "hash": "sha256-fA9Qu+vTyMZ9REzxJ4aMg/SHCDRk4q9k4ZGUdynoHnA="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.Scripting.Common",
+    "version": "3.8.0",
+    "hash": "sha256-866jMHp8kbc1FYpKuUWnd7ViU6kGJTAxPcL/IjXrT0I="
+  },
+  {
+    "pname": "Microsoft.Win32.SystemEvents",
+    "version": "6.0.0",
+    "hash": "sha256-N9EVZbl5w1VnMywGXyaVWzT9lh84iaJ3aD48hIBk1zA="
+  },
+  {
+    "pname": "Mono.Cecil",
+    "version": "0.11.4",
+    "hash": "sha256-HrnRgFsOzfqAWw0fUxi/vkzZd8dMn5zueUeLQWA9qvs="
+  },
+  {
+    "pname": "NAudio.Core",
+    "version": "2.1.0",
+    "hash": "sha256-cVfdq9B7wwojGiTOOrcnweQyI9q7U9+uDirqjisWrd8="
+  },
+  {
+    "pname": "Newtonsoft.Json",
+    "version": "13.0.3-beta1",
+    "hash": "sha256-5Ojob9ChLfMA5XxswsFkOzeM2RslRQfrCSYw2HJX4hg="
+  },
+  {
+    "pname": "OggVorbisEncoder",
+    "version": "1.2.0",
+    "hash": "sha256-5UhHf3JJUTG968Bst/cLR30qMTe1AntntDIv8w1IkFY="
+  },
+  {
+    "pname": "Samboy063.LibCpp2IL",
+    "version": "2022.0.7.2",
+    "hash": "sha256-SuVjwfFIg0TKGLJsGTOTKeqdesYQo60jZo+LIl0w/3w="
+  },
+  {
+    "pname": "Samboy063.WasmDisassembler",
+    "version": "2022.0.2",
+    "hash": "sha256-PXf2Id+uR9LVkirqpt/xwhZzM6yzNEZSQui2c8QirMU="
+  },
+  {
+    "pname": "SixLabors.ImageSharp",
+    "version": "3.2.0",
+    "hash": "sha256-MeTyx2EoMmytE5XUl+COl2JBWQFvyVBktG9ig9hbtE0="
+  },
+  {
+    "pname": "SkiaSharp",
+    "version": "2.88.9",
+    "hash": "sha256-jZ/4nVXYJtrz9SBf6sYc/s0FxS7ReIYM4kMkrhZS+24="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.Linux",
+    "version": "2.88.9",
+    "hash": "sha256-mQ/oBaqRR71WfS66mJCvcc3uKW7CNEHoPN2JilDbw/A="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.macOS",
+    "version": "2.88.9",
+    "hash": "sha256-qvGuAmjXGjGKMzOPBvP9VWRVOICSGb7aNVejU0lLe/g="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.WebAssembly",
+    "version": "2.88.9",
+    "hash": "sha256-vgFL4Pdy3O1RKBp+T9N3W4nkH9yurZ0suo8u3gPmmhY="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.Win32",
+    "version": "2.88.9",
+    "hash": "sha256-kP5XM5GgwHGfNJfe4T2yO5NIZtiF71Ddp0pd1vG5V/4="
+  },
+  {
+    "pname": "System.ComponentModel.Annotations",
+    "version": "4.5.0",
+    "hash": "sha256-15yE2NoT9vmL9oGCaxHClQR1jLW1j1ef5hHMg55xRso="
+  },
+  {
+    "pname": "System.Drawing.Common",
+    "version": "6.0.0",
+    "hash": "sha256-/9EaAbEeOjELRSMZaImS1O8FmUe8j4WuFUw1VOrPyAo="
+  },
+  {
+    "pname": "TextMateSharp",
+    "version": "1.0.55",
+    "hash": "sha256-dhLmXXNqkI8uA62BGVYvNKXFaJL2Z7yv69PKG6rVGRY="
+  },
+  {
+    "pname": "TextMateSharp.Grammars",
+    "version": "1.0.55",
+    "hash": "sha256-PnFNoItgnHuyrc8/yhTOCHbX2wUpy4rkQciSpzIYpMM="
+  },
+  {
+    "pname": "Tmds.DBus.Protocol",
+    "version": "0.21.3",
+    "hash": "sha256-HVEIHSeSe29ergHxsNvWYu3o7Ai8VZKo09yFn+miTnI="
+  }
+]
diff --git a/pkgs/by-name/ua/uabea/package.nix b/pkgs/by-name/ua/uabea/package.nix
new file mode 100644
index 000000000000..6b75dda69037
--- /dev/null
+++ b/pkgs/by-name/ua/uabea/package.nix
@@ -0,0 +1,143 @@
+{
+  lib,
+  stdenv,
+  buildDotnetModule,
+  dotnetCorePackages,
+  fetchFromGitHub,
+  autoPatchelfHook,
+  copyDesktopItems,
+  makeDesktopItem,
+  wrapGAppsHook3,
+  gnumake,
+  gtk3,
+  fontconfig,
+  libice,
+  libsm,
+  libx11,
+  libxcursor,
+  libxi,
+  libxrandr,
+  nix-update-script,
+}:
+
+buildDotnetModule (finalAttrs: {
+  pname = "uabea";
+  version = "8";
+
+  src = fetchFromGitHub {
+    owner = "nesrak1";
+    repo = "UABEA";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-h132kbX2S9fySE7p1n/nixaq8mqoP+aQxYsjUt1Qu9w=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  patches = [
+    ./config-directory.patch
+    ./security-dependencies.patch
+  ];
+
+  postPatch = ''
+    # .NET 6 is unsupported; build and run using .NET 10 instead.
+    substituteInPlace */*.csproj --replace-fail net6.0 net10.0
+  '';
+
+  preConfigure = ''
+    # The native texture wrapper is built with make on Linux; the standalone
+    # texture preview application is only used for upstream development.
+    dotnet sln UABEAvalonia.sln remove \
+      TexToolWrap/TexToolWrap.vcxproj \
+      TexturePluginPreview/TexturePluginPreview.csproj
+  '';
+
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  projectFile = "UABEAvalonia.sln";
+  nugetDeps = ./deps.json;
+  executables = [ "UABEAvalonia" ];
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    copyDesktopItems
+    gnumake
+    stdenv.cc
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk3
+    (lib.getLib stdenv.cc.cc)
+  ];
+
+  runtimeDeps = [
+    fontconfig
+    gtk3
+    libice
+    libsm
+    libx11
+    libxcursor
+    libxi
+    libxrandr
+  ];
+
+  # The apphost and NuGet libraries are already patched by the .NET hooks.
+  dontAutoPatchelf = true;
+
+  postFixup = ''
+    autoPatchelf "$out/lib/uabea/"*.so
+  '';
+
+  postInstall = ''
+    # Publishing the solution puts the plugin assemblies beside the executable.
+    mkdir -p "$out/lib/uabea/plugins"
+    mv "$out/lib/uabea/"{AudioClipPlugin,Fmod5Sharp,FontPlugin,NAudio.Core,OggVorbisEncoder,TextAssetPlugin,TexturePlugin}.dll \
+      "$out/lib/uabea/plugins/"
+
+    # These are copied into the main project's build directory by upstream's
+    # MSBuild targets, but are not included in dotnet publish's output.
+    install -m644 ReleaseFiles/* "$out/lib/uabea/"
+    install -m755 TexToolWrap/libtextoolwrap.so \
+      TexToolWrap/PVRTexLib/Linux_x86_64/libPVRTexLib.so \
+      TexToolWrap/ispc/linux64/libispc_texcomp.so \
+      TexToolWrap/crunch/linux64/libcrnlib.so \
+      "$out/lib/uabea/"
+
+    for size in 16 24 32 64; do
+      install -Dm644 "UABEAvalonia/Assets/uabeavalonia$size.png" \
+        "$out/share/icons/hicolor/''${size}x''${size}/apps/uabea.png"
+    done
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "uabea";
+      desktopName = "UABEA";
+      comment = finalAttrs.meta.description;
+      exec = "UABEAvalonia";
+      icon = "uabea";
+      categories = [ "Development" ];
+    })
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Unity asset bundle and serialized file reader and writer";
+    homepage = "https://github.com/nesrak1/UABEA";
+    changelog = "https://github.com/nesrak1/UABEA/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      mit
+      asl20 # ImageSharp, used in an open-source application
+      unfreeRedistributable # Bundled PVRTexLib
+    ];
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    mainProgram = "UABEAvalonia";
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode # Bundled AssetsTools.NET assemblies and NuGet dependencies
+      binaryNativeCode # Texture encoders and NuGet dependencies
+    ];
+  };
+})
diff --git a/pkgs/by-name/ua/uabea/security-dependencies.patch b/pkgs/by-name/ua/uabea/security-dependencies.patch
new file mode 100644
index 000000000000..bfe9c26f3446
--- /dev/null
+++ b/pkgs/by-name/ua/uabea/security-dependencies.patch
@@ -0,0 +1,62 @@
+Update ImageSharp and override vulnerable transitive dependencies consistently
+across the application and its plugins, including native font/image libraries.
+
+ImageSharp 3.2.0: https://github.com/SixLabors/ImageSharp/pull/3208
+HarfBuzz: https://github.com/harfbuzz/harfbuzz/security/advisories/GHSA-q4gc-p4hh-3765
+SkiaSharp: https://github.com/advisories/GHSA-j7hp-h8jx-5ppr
+Tmds.DBus.Protocol: https://github.com/advisories/GHSA-xrw6-gwf8-vvr9
+
+Retargeting to .NET 10 also removes the vulnerable System.Text.Json and
+System.Private.Uri packages, whose APIs are provided by the framework.
+
+UABEA is MIT-licensed and uses ImageSharp under the Apache-2.0 grant for
+open-source applications in its Split License. Exclude the NuGet build-time
+license-key tooling while retaining the compile/runtime assets.
+https://github.com/SixLabors/ImageSharp/blob/v3.2.0/LICENSE
+
+diff --git a/Directory.Build.props b/Directory.Build.props
+new file mode 100644
+--- /dev/null
++++ b/Directory.Build.props
+@@ -0,0 +1,17 @@
++<Project>
++  <PropertyGroup>
++    <!-- Solution builds need a RID on each project to generate apphosts. -->
++    <RuntimeIdentifier>linux-x64</RuntimeIdentifier>
++  </PropertyGroup>
++  <ItemGroup>
++    <!-- Override transitive packages in every project so publishing the solution
++         cannot overwrite a fixed assembly with an older one. -->
++    <PackageReference Include="HarfBuzzSharp" Version="14.4.0.100" />
++    <PackageReference Include="HarfBuzzSharp.NativeAssets.Linux" Version="14.4.0.100" />
++    <PackageReference Include="HarfBuzzSharp.NativeAssets.WebAssembly" Version="14.4.0.100" />
++    <PackageReference Include="SkiaSharp" Version="2.88.9" />
++    <PackageReference Include="SkiaSharp.NativeAssets.Linux" Version="2.88.9" />
++    <PackageReference Include="SkiaSharp.NativeAssets.WebAssembly" Version="2.88.9" />
++    <PackageReference Include="Tmds.DBus.Protocol" Version="0.21.3" />
++  </ItemGroup>
++</Project>
+diff --git a/UABEAvalonia/UABEAvalonia.csproj b/UABEAvalonia/UABEAvalonia.csproj
+--- a/UABEAvalonia/UABEAvalonia.csproj
++++ b/UABEAvalonia/UABEAvalonia.csproj
+@@ -22,7 +22,7 @@
+     <PackageReference Include="Mono.Cecil" Version="0.11.4" />
+     <PackageReference Include="Newtonsoft.Json" Version="13.0.3-beta1" />
+     <PackageReference Include="Samboy063.LibCpp2IL" Version="2022.0.7.2" />
+-    <PackageReference Include="SixLabors.ImageSharp" Version="3.1.4" />
++    <PackageReference Include="SixLabors.ImageSharp" Version="3.2.0" ExcludeAssets="build;buildTransitive" />
+   </ItemGroup>
+   <ItemGroup>
+     <AvaloniaResource Include="Assets\**" />
+diff --git a/TexturePlugin/TexturePlugin.csproj b/TexturePlugin/TexturePlugin.csproj
+--- a/TexturePlugin/TexturePlugin.csproj
++++ b/TexturePlugin/TexturePlugin.csproj
+@@ -17,7 +17,7 @@
+     <PackageReference Include="Avalonia.Themes.Fluent" Version="11.0.1" />
+     <PackageReference Include="Avalonia.Themes.Simple" Version="11.0.1" />
+     <PackageReference Include="Mono.Cecil" Version="0.11.4" />
+-    <PackageReference Include="SixLabors.ImageSharp" Version="3.1.4" />
++    <PackageReference Include="SixLabors.ImageSharp" Version="3.2.0" ExcludeAssets="build;buildTransitive" />
+   </ItemGroup>
+ 
+   <ItemGroup>
