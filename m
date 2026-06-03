From: "Devin Droddy" <devin@justdeeevin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brickvault: init at 1.2.1
Date: Wed, 03 Jun 2026 20:49:09 +0000
Message-ID: <527726.patch.3d4c09c0dde2@nixpkgs.nixlore.dev>
In-Reply-To: <527726@nixpkgs.nixlore.dev>
References: <527726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527726/commits/3d4c09c0dde2c759a3ca3b683efc4365959bc389
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brickvault/csproj.patch     |  13 ++
 pkgs/by-name/br/brickvault/deps.json        | 157 ++++++++++++++++++++
 pkgs/by-name/br/brickvault/package.nix      |  87 +++++++++++
 pkgs/by-name/br/brickvault/ui-version.patch |  13 ++
 4 files changed, 270 insertions(+)
 create mode 100644 pkgs/by-name/br/brickvault/csproj.patch
 create mode 100644 pkgs/by-name/br/brickvault/deps.json
 create mode 100644 pkgs/by-name/br/brickvault/package.nix
 create mode 100644 pkgs/by-name/br/brickvault/ui-version.patch

diff --git a/pkgs/by-name/br/brickvault/csproj.patch b/pkgs/by-name/br/brickvault/csproj.patch
new file mode 100644
index 000000000000..499def95e153
--- /dev/null
+++ b/pkgs/by-name/br/brickvault/csproj.patch
@@ -0,0 +1,13 @@
+diff --git a/BrickVaultApp.csproj b/BrickVaultApp.csproj
+index 584ab3c..62acdeb 100644
+--- a/BrickVaultApp.csproj
++++ b/BrickVaultApp.csproj
+@@ -17,6 +17,8 @@
+     <PackageReference Include="Avalonia.Desktop" Version="11.2.1" />
+     <PackageReference Include="Avalonia.Themes.Fluent" Version="11.2.1" />
+     <PackageReference Include="Avalonia.Fonts.Inter" Version="11.2.1" />
++    <PackageReference Include="Avalonia.Controls.ColorPicker" Version="11.2.1" />
++    <PackageReference Include="Avalonia.Controls.DataGrid" Version="11.2.1" />
+     <!--Condition below is needed to remove Avalonia.Diagnostics package from build output in Release configuration.-->
+     <PackageReference Include="Avalonia.Diagnostics" Version="11.2.1">
+       <IncludeAssets Condition="'$(Configuration)' != 'Debug'">None</IncludeAssets>
diff --git a/pkgs/by-name/br/brickvault/deps.json b/pkgs/by-name/br/brickvault/deps.json
new file mode 100644
index 000000000000..da14ccda3bf8
--- /dev/null
+++ b/pkgs/by-name/br/brickvault/deps.json
@@ -0,0 +1,157 @@
+[
+  {
+    "pname": "Avalonia",
+    "version": "11.2.1",
+    "hash": "sha256-KdjhwDKlii12v7HNI3NsYAM1qYoXKRsVN2scQJbYMTc="
+  },
+  {
+    "pname": "Avalonia.Angle.Windows.Natives",
+    "version": "2.1.22045.20230930",
+    "hash": "sha256-RxPcWUT3b/+R3Tu5E5ftpr5ppCLZrhm+OTsi0SwW3pc="
+  },
+  {
+    "pname": "Avalonia.BuildServices",
+    "version": "0.0.29",
+    "hash": "sha256-WPHRMNowRnYSCh88DWNBCltWsLPyOfzXGzBqLYE7tRY="
+  },
+  {
+    "pname": "Avalonia.Controls.ColorPicker",
+    "version": "11.2.1",
+    "hash": "sha256-yhjVW5pH8Y0JF1vbfcdL5MQfx24wb+Lkp8OBo51he8U="
+  },
+  {
+    "pname": "Avalonia.Controls.DataGrid",
+    "version": "11.2.1",
+    "hash": "sha256-IFzA7ztuhgddckQV9DlwkUTSk3RQqkJddCHAtu9yhbY="
+  },
+  {
+    "pname": "Avalonia.Desktop",
+    "version": "11.2.1",
+    "hash": "sha256-Bu4ZEu81g6oWnxd+ew9BZ8zwYETjY8InQsaYvYnGqX4="
+  },
+  {
+    "pname": "Avalonia.Diagnostics",
+    "version": "11.2.1",
+    "hash": "sha256-gJhi2clOc+a4NDRZfEoT5BwLTq8DLAWtaxo5FI/OJaY="
+  },
+  {
+    "pname": "Avalonia.Fonts.Inter",
+    "version": "11.2.1",
+    "hash": "sha256-hX514Rhs9inXk7fXOL7siMOOHi9XR8S2As3ffR8Wp18="
+  },
+  {
+    "pname": "Avalonia.FreeDesktop",
+    "version": "11.2.1",
+    "hash": "sha256-2j9VfG8uD2BVF+p9REPQ4dp8E41vUh+R3Lh6v5AVmHA="
+  },
+  {
+    "pname": "Avalonia.Native",
+    "version": "11.2.1",
+    "hash": "sha256-bBJsvp6gHfBcAWPNKpAAFCk1Wi0gP3tw4qimI93px0U="
+  },
+  {
+    "pname": "Avalonia.Remote.Protocol",
+    "version": "11.2.1",
+    "hash": "sha256-RlO65QbExBdjEUY66CTlHefRdTZWzZbN4ksibVXxKv4="
+  },
+  {
+    "pname": "Avalonia.Skia",
+    "version": "11.2.1",
+    "hash": "sha256-F8Q4q5MaeyCkAm4rc6dPG1DhH5mZMvGzzyr2Z3AUe8s="
+  },
+  {
+    "pname": "Avalonia.Themes.Fluent",
+    "version": "11.2.1",
+    "hash": "sha256-yDCJJ9OkL5EIEXr05pdnOK1p+Yp7YIRJn4MVjLX84kE="
+  },
+  {
+    "pname": "Avalonia.Themes.Simple",
+    "version": "11.2.1",
+    "hash": "sha256-cdMQ03nOT8jL9cnZrntpzfwgMF/dctE9610eXPV60tA="
+  },
+  {
+    "pname": "Avalonia.Win32",
+    "version": "11.2.1",
+    "hash": "sha256-QsQXXKz8vqKwaijR/fZINXHH7Hripwdm+92i9f1k3Xg="
+  },
+  {
+    "pname": "Avalonia.X11",
+    "version": "11.2.1",
+    "hash": "sha256-Y2Zem7GhWFHHUwwDT1qUldUCRt8vWZZXi3Fxq+p/Pdg="
+  },
+  {
+    "pname": "DialogHost.Avalonia",
+    "version": "0.8.1",
+    "hash": "sha256-5gMb8Ap53YFIyFYfpceAd53RzlK0OF5PbiQtyCT5hew="
+  },
+  {
+    "pname": "HarfBuzzSharp",
+    "version": "7.3.0.2",
+    "hash": "sha256-ibgoqzT1NV7Qo5e7X2W6Vt7989TKrkd2M2pu+lhSDg8="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.Linux",
+    "version": "7.3.0.2",
+    "hash": "sha256-SSfyuyBaduGobJW+reqyioWHhFWsQ+FXa2Gn7TiWxrU="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.macOS",
+    "version": "7.3.0.2",
+    "hash": "sha256-dmEqR9MmpCwK8AuscfC7xUlnKIY7+Nvi06V0u5Jff08="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.WebAssembly",
+    "version": "7.3.0.3-preview.2.2",
+    "hash": "sha256-1NlcTnXrWUYZ2r2/N3SPxNIjNcyIpiiv3g7h8XxpNkM="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.Win32",
+    "version": "7.3.0.2",
+    "hash": "sha256-x4iM3NHs9VyweG57xA74yd4uLuXly147ooe0mvNQ8zo="
+  },
+  {
+    "pname": "MessageBox.Avalonia",
+    "version": "3.2.0",
+    "hash": "sha256-LoB1rWPLGmeCypbn54qwE7T9nxHDqFVIJNL6qezS6Kw="
+  },
+  {
+    "pname": "MicroCom.Runtime",
+    "version": "0.11.0",
+    "hash": "sha256-VdwpP5fsclvNqJuppaOvwEwv2ofnAI5ZSz2V+UEdLF0="
+  },
+  {
+    "pname": "SkiaSharp",
+    "version": "2.88.8",
+    "hash": "sha256-rD5gc4SnlRTXwz367uHm8XG5eAIQpZloGqLRGnvNu0A="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.Linux",
+    "version": "2.88.8",
+    "hash": "sha256-fOmNbbjuTazIasOvPkd2NPmuQHVCWPnow7AxllRGl7Y="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.macOS",
+    "version": "2.88.8",
+    "hash": "sha256-CdcrzQHwCcmOCPtS8EGtwsKsgdljnH41sFytW7N9PmI="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.WebAssembly",
+    "version": "2.88.8",
+    "hash": "sha256-GWWsE98f869LiOlqZuXMc9+yuuIhey2LeftGNk3/z3w="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.Win32",
+    "version": "2.88.8",
+    "hash": "sha256-b8Vb94rNjwPKSJDQgZ0Xv2dWV7gMVFl5GwTK/QiZPPM="
+  },
+  {
+    "pname": "System.IO.Pipelines",
+    "version": "8.0.0",
+    "hash": "sha256-LdpB1s4vQzsOODaxiKstLks57X9DTD5D6cPx8DE1wwE="
+  },
+  {
+    "pname": "Tmds.DBus.Protocol",
+    "version": "0.20.0",
+    "hash": "sha256-CRW/tkgsuBiBJfRwou12ozRQsWhHDooeP88E5wWpWJw="
+  }
+]
diff --git a/pkgs/by-name/br/brickvault/package.nix b/pkgs/by-name/br/brickvault/package.nix
new file mode 100644
index 000000000000..c28e3528ce73
--- /dev/null
+++ b/pkgs/by-name/br/brickvault/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  buildDotnetModule,
+  fetchFromGitHub,
+  dotnetCorePackages,
+  makeDesktopItem,
+  copyDesktopItems,
+}:
+buildDotnetModule (
+  finalAttrs:
+  let
+    BrickVault-source = fetchFromGitHub {
+      owner = "connorh315";
+      repo = "BrickVault";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-psVlD5T5DZx15O2TuXsSg3UIhj0zVK4p+gckk3EdM7U=";
+    };
+  in
+  {
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    pname = "brickvault";
+    version = "1.2.1";
+    src = fetchFromGitHub {
+      owner = "connorh315";
+      repo = "BrickVaultApp";
+      rev = "6ccfe16632ec1c1e547a4cac27432d52efc4254f";
+      hash = "sha256-yTaTtaiDlxBMcdOvDIvrSrGM3HBT9KTwj5eKqvxHDGg=";
+    };
+
+    postUnpack = ''
+      cp -r ${BrickVault-source} BrickVault
+      chmod -R +w BrickVault
+    '';
+
+    patches = [
+      ./csproj.patch
+      ./ui-version.patch
+    ];
+
+    projectFile = "BrickVaultApp.csproj";
+    nugetDeps = ./deps.json;
+
+    dotnet-sdk = dotnetCorePackages.sdk_8_0;
+
+    nativeBuildInputs = [ copyDesktopItems ];
+    postInstall = "install -Dm644 ${BrickVault-source}/Images/brickvaultico.png $out/share/icons/hicolor/1024x1024/apps/BrickVault.png";
+
+    desktopItems = [
+      (makeDesktopItem {
+        name = "brickvault";
+        desktopName = "BrickVault";
+        comment = "Archive extractor for LEGO TTGames";
+        icon = "BrickVault";
+        exec = "BrickVaultApp";
+        terminal = false;
+        startupWMClass = "BrickVaultApp";
+        categories = [
+          "Utility"
+          "FileTools"
+          "Archiving"
+        ];
+        keywords = [
+          "LEGO"
+          "TT Games"
+          "DAT"
+          "Archive"
+          "Extractor"
+          "Viewer"
+          "Asset"
+          "Resource"
+          "Game"
+        ];
+      })
+    ];
+
+    meta = with lib; {
+      description = "Archive extractor for LEGO TTGames";
+      homepage = "https://github.com/connorh315/BrickVault";
+      license = licenses.unfree; # no license
+      mainProgram = "BrickVaultApp";
+      maintainers = with maintainers; [ justdeeevin ];
+      platforms = platforms.all;
+    };
+  }
+)
diff --git a/pkgs/by-name/br/brickvault/ui-version.patch b/pkgs/by-name/br/brickvault/ui-version.patch
new file mode 100644
index 000000000000..7847a68e19b0
--- /dev/null
+++ b/pkgs/by-name/br/brickvault/ui-version.patch
@@ -0,0 +1,13 @@
+diff --git a/Settings/AppSettings.cs b/Settings/AppSettings.cs
+index 6296c85..13a4caf 100644
+--- a/Settings/AppSettings.cs
++++ b/Settings/AppSettings.cs
+@@ -12,7 +12,7 @@ namespace BrickVaultApp.Settings
+     public class AppSettings : INotifyPropertyChanged
+     {
+         public const string AppName = "BrickVault";
+-        public const string Version = "1.2.0";
++        public const string Version = "1.2.1";
+ 
+         public static string AppString => $"{AppName} {Version}";
+ 
