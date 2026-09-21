From: "alper-han" <89567766+alper-han@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] crossmacro: update UI to 1.5.0
Date: Mon, 21 Sep 2026 00:11:13 +0000
Message-ID: <565380.patch.56dde4259e95@nixpkgs.nixlore.dev>
In-Reply-To: <565380@nixpkgs.nixlore.dev>
References: <565380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565380/commits/56dde4259e95de7048bad64894037561a50a3e41
X-GitHub-Login: alper-han
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crossmacro/deps.json   | 177 ++++++++++++-----------
 pkgs/by-name/cr/crossmacro/package.nix | 192 ++++++++++++++++---------
 2 files changed, 212 insertions(+), 157 deletions(-)

diff --git a/pkgs/by-name/cr/crossmacro/deps.json b/pkgs/by-name/cr/crossmacro/deps.json
index 7c28f70ff48d..d6d746f659c4 100644
--- a/pkgs/by-name/cr/crossmacro/deps.json
+++ b/pkgs/by-name/cr/crossmacro/deps.json
@@ -1,8 +1,8 @@
 [
   {
     "pname": "Avalonia",
-    "version": "12.0.4",
-    "hash": "sha256-sHu0eifno4DJ0Tnl3v4e3OZY1oy41OO482UfKVkQfK0="
+    "version": "12.1.2",
+    "hash": "sha256-mZh0FMY6w5kzRqhKhSAG35Y/+Dn5bRQFV+4x+IUNsI8="
   },
   {
     "pname": "Avalonia.BuildServices",
@@ -11,59 +11,59 @@
   },
   {
     "pname": "Avalonia.Fonts.Inter",
-    "version": "12.0.4",
-    "hash": "sha256-h0Nlzl9gpvt2z24lsJBD7l56ceCcZfOQKSzGOARgNV8="
+    "version": "12.1.2",
+    "hash": "sha256-Arv2YbLBb7mDoeiTPk5KukrmThsTj/KvxfEcfH0D0Kg="
   },
   {
     "pname": "Avalonia.FreeDesktop",
-    "version": "12.0.4",
-    "hash": "sha256-mj1icR/oMR4b6AygR3/ycq39DMuEpXHPy/fWeuwLYs8="
+    "version": "12.1.2",
+    "hash": "sha256-Esxo2rYv/MSVmdWqY5nu1Vd4YcAr87mg4o56maQaaSs="
   },
   {
     "pname": "Avalonia.FreeDesktop.AtSpi",
-    "version": "12.0.4",
-    "hash": "sha256-FgfModA3bLccR6HM91A/+0198SR4NWg8zZIA3EE4wW8="
+    "version": "12.1.2",
+    "hash": "sha256-XMWyVgn3S5x9Z0fzffD2lSQvhJKMCjLDUlFizUqp4aQ="
   },
   {
     "pname": "Avalonia.HarfBuzz",
-    "version": "12.0.4",
-    "hash": "sha256-tpTETc9r5b0CtXiYZEVgV57Tubqh3BS22+oq/ZU4YRQ="
+    "version": "12.1.2",
+    "hash": "sha256-M2+qSEJk3MncUvFQmA5I5S+Vjf7o5aHnpgXqbbrVT2s="
   },
   {
-    "pname": "Avalonia.Remote.Protocol",
-    "version": "12.0.4",
-    "hash": "sha256-uuc61RM/WBfRmWCcBkoenLCreOxEGcF8U4t8RptrxiE="
+    "pname": "Avalonia.Native",
+    "version": "12.1.2",
+    "hash": "sha256-46paePGddiQlQqvy6fg/QLmlKaV6B1tDbckd/pRYWMk="
   },
   {
-    "pname": "Avalonia.Skia",
-    "version": "12.0.0",
-    "hash": "sha256-w8i8lTkf3yp78rPxg7LlcsrKF/K3J7ATOTy3D/Bt6CA="
+    "pname": "Avalonia.Remote.Protocol",
+    "version": "12.1.2",
+    "hash": "sha256-IPuepoUzVR+llgU9CInvkrTYW00CVHdzewzE6QYcZV0="
   },
   {
     "pname": "Avalonia.Skia",
-    "version": "12.0.4",
-    "hash": "sha256-ba80KHyzW0NdoDK3iPntbi3NKEnh2c1rbrv4mu2xWcI="
+    "version": "12.1.2",
+    "hash": "sha256-K4vnkvwFFGdbPKzpfD+MCKbY3fmmCMroSzJanPVlI0A="
   },
   {
     "pname": "Avalonia.Themes.Fluent",
-    "version": "12.0.4",
-    "hash": "sha256-8b0+L0zU8J0csMkuRzeebsU/BENxD0iP2y5rSRmeMMk="
+    "version": "12.1.2",
+    "hash": "sha256-wBngLXs5jn3Pk+UWz+uz9ftGPOStpt++NQTHswsvPr8="
+  },
+  {
+    "pname": "Avalonia.Wayland",
+    "version": "12.1.2",
+    "hash": "sha256-C7Ra0Dsz8F6d7ap2b0mqvj8vf+JZzbvWjnOAcLPgbic="
   },
   {
     "pname": "Avalonia.X11",
-    "version": "12.0.4",
-    "hash": "sha256-r6cV/4kqiZ6lBNgN2HrYagG41JFZrOe7GZzbSelBT2g="
+    "version": "12.1.2",
+    "hash": "sha256-lu2v/wUT7MGeCood/qfjizTrf8Bq1Nd/wpjcrrdMWOw="
   },
   {
     "pname": "CommunityToolkit.Mvvm",
     "version": "8.4.2",
     "hash": "sha256-jLS1vo6V+fHsJs80HYT77oJE6IEC68fIgkLpYODjWAU="
   },
-  {
-    "pname": "ExCSS",
-    "version": "4.3.1",
-    "hash": "sha256-nNn5+YEaqKSULhtDsImNEyndU/MHna7VpZNUExmo80o="
-  },
   {
     "pname": "HarfBuzzSharp",
     "version": "8.3.1.3",
@@ -91,38 +91,83 @@
   },
   {
     "pname": "MicroCom.Runtime",
-    "version": "0.11.4",
-    "hash": "sha256-hd13T4Z9DsF1Sb56bS+SDpWjksJVzb4m/Kp37jaUhkU="
+    "version": "0.11.6",
+    "hash": "sha256-RTr200R3sZuyxi0XQ25ox2p1kVt5R1CbH/YBs21+eNg="
+  },
+  {
+    "pname": "Microsoft.Extensions.AI.Abstractions",
+    "version": "10.8.3",
+    "hash": "sha256-e+fhDQZj77lN2+1gXVwDzP6Au2hSykTNuh3R547nynY="
+  },
+  {
+    "pname": "Microsoft.Extensions.Caching.Abstractions",
+    "version": "10.0.10",
+    "hash": "sha256-xmMZMFEFI4PQIZzbpDgSNeD/A6HIzpPbMjrR7OtGNrQ="
+  },
+  {
+    "pname": "Microsoft.Extensions.Configuration.Abstractions",
+    "version": "10.0.10",
+    "hash": "sha256-Yy3rpOIm1VEPdYTyGeG7S8bNT+ABaSJiYgsVWVeZGtU="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
-    "version": "10.0.8",
-    "hash": "sha256-eKex/vpm5A4o2WV6sJyjqKPydWhekJFO6wrH0V7RyBY="
+    "version": "10.0.11",
+    "hash": "sha256-xuwGge8n7OjS+uS85QiR0LdDORIJ1gm6w3hMXtvuWj8="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "10.0.8",
-    "hash": "sha256-HV30fu+lF/GYkeVP+Yq/EU1FzgdMqwqlepCpvxUgugE="
+    "version": "10.0.11",
+    "hash": "sha256-5PZeQgWmVo8K+7GgKEVAd6xcn+3XVNVzT4cg/DBtjqY="
   },
   {
-    "pname": "Serilog",
-    "version": "4.0.0",
-    "hash": "sha256-j8hQ5TdL1TjfdGiBO9PyHJFMMPvATHWN1dtrrUZZlNw="
+    "pname": "Microsoft.Extensions.Diagnostics.Abstractions",
+    "version": "10.0.10",
+    "hash": "sha256-vhV6KFhBBYbgapGanySiHhycnHSVqPqIyng8OxAXiQ8="
   },
   {
-    "pname": "Serilog",
-    "version": "4.1.0",
-    "hash": "sha256-r89nJ5JE5uZlsRrfB8QJQ1byVVfCWQbySKQ/m9PYj0k="
+    "pname": "Microsoft.Extensions.FileProviders.Abstractions",
+    "version": "10.0.10",
+    "hash": "sha256-u3nTCZpqqn6HIVm0O24ZmmyyNlbmUjmq8ADeKMu4JyU="
   },
   {
-    "pname": "Serilog",
-    "version": "4.2.0",
-    "hash": "sha256-7f3EpCsEbDxXgsuhE430KVI14p7oDUuCtwRpOCqtnbs="
+    "pname": "Microsoft.Extensions.Hosting.Abstractions",
+    "version": "10.0.10",
+    "hash": "sha256-WViaKd0cbHaXzFYd6CuoXv/O0Rebn5YWxAbmb6FYGCA="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging.Abstractions",
+    "version": "10.0.10",
+    "hash": "sha256-mcqRSYG3QtBlCAUbx7MmaSvG6KKtAFx+E1Z4dAWoTWY="
+  },
+  {
+    "pname": "Microsoft.Extensions.Options",
+    "version": "10.0.10",
+    "hash": "sha256-S4kPHsyGWpCtmdj+S/IUnZOqYAA3RhhZw76WWq6Qswg="
+  },
+  {
+    "pname": "Microsoft.Extensions.Primitives",
+    "version": "10.0.10",
+    "hash": "sha256-qOKbxamHl3b+fbpLQs3Ajnga4cz1e50SzQQCrXyo8cc="
+  },
+  {
+    "pname": "ModelContextProtocol",
+    "version": "2.2.0",
+    "hash": "sha256-2XBOEtVBLJcUfHTdiVJEELuthuCbyWRyE02ccmnVxvw="
+  },
+  {
+    "pname": "ModelContextProtocol.Core",
+    "version": "2.2.0",
+    "hash": "sha256-FGsoB511LOIWZR9IKH9YRukGHhUlwIGBw4VP7xobero="
+  },
+  {
+    "pname": "NWayland",
+    "version": "0.11.0",
+    "hash": "sha256-6I5F9aYQCP7JWsNMCkvUCYvsp20Gn+eYNO2ySuKUuhY="
   },
   {
     "pname": "Serilog",
-    "version": "4.3.1",
-    "hash": "sha256-TY+GaQYnyDfOGl0gi67xDyUMOuV/mjz8BU66/UsmStI="
+    "version": "4.4.0",
+    "hash": "sha256-tP4X06ThcDVL6XXtYIhdJyxn4uL9jLL0s3DRO6HNQk8="
   },
   {
     "pname": "Serilog.Sinks.Async",
@@ -139,16 +184,6 @@
     "version": "7.0.0",
     "hash": "sha256-LxZYUoUPkCjIIVarJilnXnqQiMrFNJtoRilmzTNtUjo="
   },
-  {
-    "pname": "ShimSkiaSharp",
-    "version": "5.0.0",
-    "hash": "sha256-zNZuDK+xWu4wl5NZG4z2JhuaYN/I6i70s3U5yKD6OGw="
-  },
-  {
-    "pname": "SkiaSharp",
-    "version": "3.119.2",
-    "hash": "sha256-A9F397K5FfLeOsNZacKmUh4IU/WMK60B4Z6TEtS/oqo="
-  },
   {
     "pname": "SkiaSharp",
     "version": "3.119.4",
@@ -174,39 +209,9 @@
     "version": "3.119.4",
     "hash": "sha256-WlaYsbTh/cn/6YaN9odNtfpp8hpN52unGgGlQum0M5E="
   },
-  {
-    "pname": "Svg.Animation",
-    "version": "5.0.0",
-    "hash": "sha256-paKYinI4AxOnVo+NKihYD5MA/6yu57CdL9a4J/ncGww="
-  },
-  {
-    "pname": "Svg.Controls.Skia.Avalonia",
-    "version": "12.0.0.11",
-    "hash": "sha256-/JXGujh32o9MOTe1aCoyGg0mn0/eJVia8f2iP6eN2Oc="
-  },
-  {
-    "pname": "Svg.Custom",
-    "version": "5.0.0",
-    "hash": "sha256-WUu3lT9byGpjiwHnmzYUJey5T7sWPoMK5EZP6+UkgFY="
-  },
-  {
-    "pname": "Svg.Model",
-    "version": "5.0.0",
-    "hash": "sha256-ROHls25fS8Y7MV70S2pzEqWkwTGeTOq9bfYd0QjEDuM="
-  },
-  {
-    "pname": "Svg.SceneGraph",
-    "version": "5.0.0",
-    "hash": "sha256-OA1qMUlnj7aJBltK0Mnwz2A8lv7ux8DveWt7gagojuc="
-  },
-  {
-    "pname": "Svg.Skia",
-    "version": "5.0.0",
-    "hash": "sha256-5o1HX5Eborn2GG1ns34ArYXeo2bEuIib9iXhMCSHoA8="
-  },
   {
     "pname": "Tmds.DBus.Protocol",
-    "version": "0.92.0",
-    "hash": "sha256-WZSB9eqSOIzsBfnpOJDIIopIhNxAH+UcZuD6W94PIN4="
+    "version": "0.95.1",
+    "hash": "sha256-LUum1jB4RxzgfoqwxKoTRe7UdhTikbBh5Em7g4gvp3U="
   }
 ]
diff --git a/pkgs/by-name/cr/crossmacro/package.nix b/pkgs/by-name/cr/crossmacro/package.nix
index efaadbb500d8..baec9bec4c57 100644
--- a/pkgs/by-name/cr/crossmacro/package.nix
+++ b/pkgs/by-name/cr/crossmacro/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildDotnetModule,
   dotnetCorePackages,
   fetchFromGitHub,
@@ -7,6 +8,10 @@
   clang,
   autoPatchelfHook,
   nix-update-script,
+  testers,
+  desktop-file-utils,
+  file,
+  appstream,
   fontconfig,
   freetype,
   expat,
@@ -28,44 +33,15 @@
   pipewire,
 }:
 
-buildDotnetModule rec {
-  pname = "crossmacro";
-  version = "1.3.1";
-
-  src = fetchFromGitHub {
-    owner = "alper-han";
-    repo = "CrossMacro";
-    tag = "v${version}";
-    hash = "sha256-2L25A2OO2Ju6n1QlblNBtKva1PfbidFz/QESjLBVuSU=";
-  };
-
-  projectFile = "src/CrossMacro.UI.Linux/CrossMacro.UI.Linux.csproj";
-  nugetDeps = ./deps.json;
-
-  dotnet-sdk = dotnetCorePackages.sdk_10_0;
-  dotnet-runtime = null;
-
-  executables = [ "CrossMacro.UI" ];
-  buildType = "Release";
-  selfContainedBuild = true;
-
-  dotnetFlags = [
-    "-p:PublishAot=true"
-    "-p:PublishReadyToRun=false"
-    "-p:OptimizationPreference=Speed"
-    "-p:StripSymbols=true"
-    "-p:IlcTrimMetadata=true"
-    "-p:DebugType=None"
-    "-p:DebugSymbols=false"
-    "-p:Version=${version}"
-  ];
-
-  buildInputs = runtimeDeps;
-
-  runtimeDeps = [
+let
+  isLinux = stdenv.hostPlatform.isLinux;
+  isDarwin = stdenv.hostPlatform.isDarwin;
+  commonLibs = [
     zlib
     icu
     openssl
+  ];
+  linuxLibs = [
     fontconfig
     freetype
     expat
@@ -83,60 +59,134 @@ buildDotnetModule rec {
     libxkbcommon
     pipewire
   ];
+  runtimeLibs = map lib.getLib (commonLibs ++ lib.optionals isLinux linuxLibs);
+  uiHostProject =
+    if isDarwin then
+      "src/CrossMacro.UI.MacOS/CrossMacro.UI.MacOS.csproj"
+    else
+      "src/CrossMacro.UI.Linux/CrossMacro.UI.Linux.csproj";
+in
+buildDotnetModule (finalAttrs: {
+  pname = "crossmacro";
+  version = "1.5.0";
+
+  src = fetchFromGitHub {
+    owner = "alper-han";
+    repo = "CrossMacro";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JV3Fa7LVhts6TXOWL+0vnKxH1FbMSm/AELUgYUgVLco=";
+  };
+
+  projectFile = uiHostProject;
+  nugetDeps = ./deps.json;
+
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  dotnet-runtime = null;
+
+  # The upstream profile publishes a self-contained Native AOT binary without
+  # a .NET apphost; keep the builder settings aligned with that contract.
+  buildType = "Release";
+  selfContainedBuild = true;
+  useAppHost = false;
+  executables = lib.optional isDarwin "CrossMacro.UI";
+  dotnetFlags = [
+    "-p:CrossMacroPublishProfile=native-aot"
+    "-p:Version=${finalAttrs.version}"
+  ];
+
+  buildInputs = lib.optionals isLinux runtimeLibs;
+  runtimeDependencies = lib.optionals isLinux runtimeLibs;
 
   nativeBuildInputs = [
     installShellFiles
     clang
-    autoPatchelfHook
-  ];
+  ]
+  ++ lib.optionals isLinux [ autoPatchelfHook ];
 
   postInstall = ''
     installManPage docs/man/crossmacro.1
-
-    install -Dm644 scripts/assets/CrossMacro.desktop $out/share/applications/crossmacro.desktop
-    substituteInPlace $out/share/applications/crossmacro.desktop \
-      --replace-fail "Exec=crossmacro" "Exec=$out/lib/crossmacro/CrossMacro.UI"
+  ''
+  + lib.optionalString isLinux ''
+    install -Dm644 scripts/assets/CrossMacro.desktop \
+      $out/share/applications/CrossMacro.desktop
+    substituteInPlace $out/share/applications/CrossMacro.desktop \
+      --replace-fail "Exec=crossmacro" \
+        "Exec=$out/lib/crossmacro/CrossMacro.UI"
 
     for size in 16 32 48 64 128 256 512; do
-      install -Dm644 src/CrossMacro.UI/Assets/icons/''${size}x''${size}/apps/crossmacro.png \
-        $out/share/icons/hicolor/''${size}x''${size}/apps/crossmacro.png
+      install -Dm644 \
+        src/CrossMacro.UI/Assets/icons/$size"x"$size/apps/crossmacro.png \
+        $out/share/icons/hicolor/$size"x"$size/apps/crossmacro.png
     done
 
-    install -Dm644 scripts/assets/io.github.alper-han.CrossMacro.metainfo.xml \
-      $out/share/metainfo/io.github.alper-han.CrossMacro.metainfo.xml
-  '';
-
-  postFixup = ''
-    # Align wrapper and ELF paths so KWin's strict /proc/<pid>/exe check grants Wayland permissions.
-    # Move the real ELF binary to .CrossMacro.UI-wrapped
-    mv $out/lib/crossmacro/CrossMacro.UI \
-       $out/lib/crossmacro/.CrossMacro.UI-wrapped
-
-    # Move the buildDotnetModule wrapper from bin/ into lib/ so
-    # its path matches what KWin resolves after unwrapping.
-    mv $out/bin/CrossMacro.UI $out/lib/crossmacro/CrossMacro.UI
-
-    # Update the wrapper's exec target to the renamed binary
-    substituteInPlace $out/lib/crossmacro/CrossMacro.UI \
+    install -Dm644 \
+      scripts/assets/io.github.alper_han.crossmacro.metainfo.xml \
+      $out/share/metainfo/io.github.alper_han.crossmacro.metainfo.xml
+    substituteInPlace $out/share/metainfo/io.github.alper_han.crossmacro.metainfo.xml \
       --replace-fail \
-        "\"$out/lib/crossmacro/CrossMacro.UI\"" \
-        "\"$out/lib/crossmacro/.CrossMacro.UI-wrapped\""
-
-    # Point bin/ entries at the lib/ wrapper
-    rm -f $out/bin/crossmacro
-    ln -s $out/lib/crossmacro/CrossMacro.UI $out/bin/CrossMacro.UI
-    ln -s $out/bin/CrossMacro.UI $out/bin/crossmacro
+        '<launchable type="desktop-id">io.github.alper_han.crossmacro.desktop</launchable>' \
+        '<launchable type="desktop-id">CrossMacro.desktop</launchable>'
+
+    mkdir -p $out/bin
+    ln -s ../lib/crossmacro/CrossMacro.UI $out/bin/CrossMacro.UI
+    ln -s CrossMacro.UI $out/bin/crossmacro
+  ''
+  + lib.optionalString isDarwin ''
+    mkdir -p $out/bin
+    ln -s CrossMacro.UI $out/bin/crossmacro
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      version = testers.runCommand {
+        name = "crossmacro-test-version";
+        nativeBuildInputs = [ finalAttrs.finalPackage ];
+        script = ''
+          test "$(crossmacro --version)" = "CrossMacro.UI v${finalAttrs.version}"
+          touch "$out"
+        '';
+      };
+    }
+    // lib.optionalAttrs isLinux {
+      desktop = testers.runCommand {
+        name = "crossmacro-desktop-contract";
+        nativeBuildInputs = [
+          appstream
+          desktop-file-utils
+          file
+        ];
+        script = ''
+          desktop=${finalAttrs.finalPackage}/share/applications/CrossMacro.desktop
+          executable=${finalAttrs.finalPackage}/lib/crossmacro/CrossMacro.UI
+
+          desktop-file-validate "$desktop"
+          grep -Fx "Exec=$executable" "$desktop"
+          grep -Fx "X-KDE-DBUS-Restricted-Interfaces=org.kde.KWin.ScreenShot2" "$desktop"
+          test -x "$executable"
+          file -L "$executable" | grep -q ELF
+          env -i "$executable" --version | grep -Fx "CrossMacro.UI v${finalAttrs.version}"
+          test "$(readlink -f ${finalAttrs.finalPackage}/bin/crossmacro)" = "$(readlink -f "$executable")"
+          test "$(readlink -f ${finalAttrs.finalPackage}/bin/CrossMacro.UI)" = "$(readlink -f "$executable")"
+          appstreamcli validate-tree --no-net ${finalAttrs.finalPackage}
+
+          touch "$out"
+        '';
+      };
+    };
+  };
 
   meta = {
-    description = "Cross-platform mouse and keyboard macro recorder and player";
+    description = "Mouse and keyboard macro recorder and automation tool";
     homepage = "https://github.com/alper-han/CrossMacro";
-    changelog = "https://github.com/alper-han/CrossMacro/releases/tag/v${version}";
+    changelog = "https://github.com/alper-han/CrossMacro/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.linux;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
     mainProgram = "crossmacro";
     maintainers = with lib.maintainers; [ alper-han ];
   };
-}
+})
