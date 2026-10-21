From: "Coca" <me@coca.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ss14-launcher: rename from space-station-14-launcher
Date: Wed, 21 Oct 2026 01:08:20 +0000
Message-ID: <576621.patch.efec878f06a3@nixpkgs.nixlore.dev>
In-Reply-To: <576621@nixpkgs.nixlore.dev>
References: <576621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576621/commits/efec878f06a3d88b6da39918165c229772e31317
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pretty much always been bugged by the name of the package so might
as well change it. This fits the name of the repository close and is shorter.
---
 .../sp/space-station-14-launcher/deps.json    | 352 ------------------
 .../sp/space-station-14-launcher/package.nix  | 137 -------
 pkgs/by-name/ss/ss14-launcher/deps.json       | 352 ++++++++++++++++++
 pkgs/by-name/ss/ss14-launcher/package.nix     | 141 +++++++
 pkgs/top-level/aliases.nix                    |   1 +
 5 files changed, 494 insertions(+), 489 deletions(-)
 delete mode 100644 pkgs/by-name/sp/space-station-14-launcher/deps.json
 delete mode 100644 pkgs/by-name/sp/space-station-14-launcher/package.nix
 create mode 100644 pkgs/by-name/ss/ss14-launcher/deps.json
 create mode 100644 pkgs/by-name/ss/ss14-launcher/package.nix

diff --git a/pkgs/by-name/sp/space-station-14-launcher/deps.json b/pkgs/by-name/sp/space-station-14-launcher/deps.json
deleted file mode 100644
index 297016604a97..000000000000
--- a/pkgs/by-name/sp/space-station-14-launcher/deps.json
+++ /dev/null
@@ -1,352 +0,0 @@
-[
-  {
-    "pname": "Avalonia",
-    "version": "11.2.4",
-    "hash": "sha256-CcdWUxqd43A4KeY1K4T5M6R1M0zuwdwyd5Qh/BAlNT4="
-  },
-  {
-    "pname": "Avalonia.Angle.Windows.Natives",
-    "version": "2.1.22045.20230930",
-    "hash": "sha256-RxPcWUT3b/+R3Tu5E5ftpr5ppCLZrhm+OTsi0SwW3pc="
-  },
-  {
-    "pname": "Avalonia.BuildServices",
-    "version": "0.0.31",
-    "hash": "sha256-wgtodGf644CsUZEBIpFKcUjYHTbnu7mZmlr8uHIxeKA="
-  },
-  {
-    "pname": "Avalonia.Controls.ColorPicker",
-    "version": "11.2.4",
-    "hash": "sha256-21Wfb4p0dCevw8Iu/Fchngt1teAnBaxEWgiUpFkerTo="
-  },
-  {
-    "pname": "Avalonia.Controls.DataGrid",
-    "version": "11.2.4",
-    "hash": "sha256-fqQBKzHcL0CwuOQ90Gp+UUZZP9OQ9U6H41bvikxQJpo="
-  },
-  {
-    "pname": "Avalonia.Desktop",
-    "version": "11.2.4",
-    "hash": "sha256-WKTOx7RNSb0fOMg5Za4j+u9DwKXDqVzHwQCEXSm7TFo="
-  },
-  {
-    "pname": "Avalonia.Diagnostics",
-    "version": "11.2.4",
-    "hash": "sha256-MUSfRXeJ1bstO2rTqWWCQyVq2EpjM5b5bxe0KxVAEU4="
-  },
-  {
-    "pname": "Avalonia.FreeDesktop",
-    "version": "11.2.4",
-    "hash": "sha256-lw8YFXR/pn0awFvFW+OhjZ2LbHonL6zwqLIz+pQp+Sk="
-  },
-  {
-    "pname": "Avalonia.Markup.Xaml.Loader",
-    "version": "11.0.0",
-    "hash": "sha256-ZpKpPjPOhJWUiUinuR+Zvo/BSr86b5WpUqIunON1zns="
-  },
-  {
-    "pname": "Avalonia.Native",
-    "version": "11.2.4",
-    "hash": "sha256-MvxivGjYerXcr70JpWe9CCXO6MU9QQgCkmZfjZCFdJM="
-  },
-  {
-    "pname": "Avalonia.Remote.Protocol",
-    "version": "11.2.4",
-    "hash": "sha256-mKQVqtzxnZu6p64ZxIHXKSIw3AxAFjhmrxCc5/1VXfc="
-  },
-  {
-    "pname": "Avalonia.Skia",
-    "version": "11.2.4",
-    "hash": "sha256-82UQGuCl5hN5kdA3Uz7hptpNnG1EPlSB6k/a6XPSuXI="
-  },
-  {
-    "pname": "Avalonia.Themes.Simple",
-    "version": "11.2.4",
-    "hash": "sha256-rnF2/bzN8AuOFlsuekOxlu+uLI7n1kIAmC36FFXMKak="
-  },
-  {
-    "pname": "Avalonia.Win32",
-    "version": "11.2.4",
-    "hash": "sha256-LJSKiLbdof8qouQhN7pY1RkMOb09IiAu/nrJFR2OybY="
-  },
-  {
-    "pname": "Avalonia.X11",
-    "version": "11.2.4",
-    "hash": "sha256-qty8D2/HlZz/7MiEhuagjlKlooDoW3fow5yJY5oX4Uk="
-  },
-  {
-    "pname": "CodeHollow.FeedReader",
-    "version": "1.2.6",
-    "hash": "sha256-uw58N3j/ZsBmBaYeXrSwg6f4ObWChM2GduwAzmNDiak="
-  },
-  {
-    "pname": "Dapper",
-    "version": "2.0.123",
-    "hash": "sha256-Ic3pMHtq5jF94tPi8l5MFDGyLnEZYofcqxbH5yDLHZY="
-  },
-  {
-    "pname": "DynamicData",
-    "version": "8.4.1",
-    "hash": "sha256-r+haH5VlmZFJTEJ3UedsYybw+oddn/CSvfm6x7PrrQ4="
-  },
-  {
-    "pname": "Fody",
-    "version": "6.9.2",
-    "hash": "sha256-rQAVA3ybnZhbX/n5QaMEg0qbM2fKTOHcLLr84CQt1G0="
-  },
-  {
-    "pname": "HarfBuzzSharp",
-    "version": "7.3.0.3",
-    "hash": "sha256-1vDIcG1aVwVABOfzV09eAAbZLFJqibip9LaIx5k+JxM="
-  },
-  {
-    "pname": "HarfBuzzSharp.NativeAssets.Linux",
-    "version": "7.3.0.3",
-    "hash": "sha256-HW5r16wdlgDMbE/IfE5AQGDVFJ6TS6oipldfMztx+LM="
-  },
-  {
-    "pname": "HarfBuzzSharp.NativeAssets.macOS",
-    "version": "7.3.0.3",
-    "hash": "sha256-UpAVfRIYY8Wh8xD4wFjrXHiJcvlBLuc2Xdm15RwQ76w="
-  },
-  {
-    "pname": "HarfBuzzSharp.NativeAssets.WebAssembly",
-    "version": "7.3.0.3",
-    "hash": "sha256-jHrU70rOADAcsVfVfozU33t/5B5Tk0CurRTf4fVQe3I="
-  },
-  {
-    "pname": "HarfBuzzSharp.NativeAssets.Win32",
-    "version": "7.3.0.3",
-    "hash": "sha256-v/PeEfleJcx9tsEQAo5+7Q0XPNgBqiSLNnB2nnAGp+I="
-  },
-  {
-    "pname": "HotAvalonia",
-    "version": "3.0.0",
-    "hash": "sha256-Y4XM1tvillcGh7Xa5ilDVIr7Inyod3fXPtu+d/LEay8="
-  },
-  {
-    "pname": "HotAvalonia.Core",
-    "version": "3.0.0",
-    "hash": "sha256-4yICwumuV1DenqjiJ6B4ULE++c6JWHcQSfdLXoNH618="
-  },
-  {
-    "pname": "HotAvalonia.Extensions",
-    "version": "3.0.0",
-    "hash": "sha256-nnn2uHkul8+73FtR3qpYA3knITG8TFKOWixmuFGAprM="
-  },
-  {
-    "pname": "HotAvalonia.Fody",
-    "version": "3.0.0",
-    "hash": "sha256-5lLLAakzPRc8HKnabMmp7Vg9zfxHxzYgR926IPeFH0A="
-  },
-  {
-    "pname": "JetBrains.Annotations",
-    "version": "2023.2.0-eap3",
-    "hash": "sha256-s+SCNDcc8ZHFQXwXte0dfI9NOmqFUQK2IjBA0atT04k="
-  },
-  {
-    "pname": "libsodium",
-    "version": "1.0.20.1",
-    "hash": "sha256-wd/z31FRbcaVGrogSNVjefEYWjNxTGzQd04DOlY1PFE="
-  },
-  {
-    "pname": "Linguini.Bundle",
-    "version": "0.8.1",
-    "hash": "sha256-SirB65XjhxBkS+OERZP1e+6l2xZl9DFLz2ST5k2x9tw="
-  },
-  {
-    "pname": "Linguini.Shared",
-    "version": "0.8.0",
-    "hash": "sha256-BnCgq61zLy6MMG6gNnZiIOjJNy/So1DPUsdR83m5ACM="
-  },
-  {
-    "pname": "Linguini.Syntax",
-    "version": "0.8.0",
-    "hash": "sha256-x5PIdYJVCvIJxsDRP0GZ1PUbAPJl6K4i+K/LNpNE1D0="
-  },
-  {
-    "pname": "MicroCom.Runtime",
-    "version": "0.11.0",
-    "hash": "sha256-VdwpP5fsclvNqJuppaOvwEwv2ofnAI5ZSz2V+UEdLF0="
-  },
-  {
-    "pname": "Microsoft.Data.Sqlite.Core",
-    "version": "7.0.4",
-    "hash": "sha256-+8pB6kjwp5dNxKZ54zM7xqWSkzQYRiB8AIw2JBeSDlY="
-  },
-  {
-    "pname": "Microsoft.NET.ILLink.Tasks",
-    "version": "8.0.0",
-    "hash": "sha256-BAbtucZQvBgbiJ51UAL/Ilx+dz96LpWmfjnnNGlcw48="
-  },
-  {
-    "pname": "Microsoft.Toolkit.Mvvm",
-    "version": "7.1.2",
-    "hash": "sha256-JOxZGQGm1WPkIpIDurQnlYk+QgHxJLPguJfCQLJ8NEM="
-  },
-  {
-    "pname": "Mono.Posix.NETStandard",
-    "version": "1.0.0",
-    "hash": "sha256-/F61k7MY/fu2FcfW7CkyjuUroKwlYAXPQFVeDs1QknY="
-  },
-  {
-    "pname": "NSec.Cryptography",
-    "version": "25.4.0",
-    "hash": "sha256-jwsuS+Kp+sD31S41tTHv/zkFqnzxnGOEty2iZVmBb6E="
-  },
-  {
-    "pname": "Robust.Natives",
-    "version": "0.2.5",
-    "hash": "sha256-XHTGa14j5A/rycs7Y7iEOmDFpbyG8abVH0pBYmvtk00="
-  },
-  {
-    "pname": "Robust.Natives.Angle",
-    "version": "0.1.1-chromium4758",
-    "hash": "sha256-UGVYx1AZ0K/vzApEshxNQinx7jg43WAMB1lf0yRtnis="
-  },
-  {
-    "pname": "Robust.Natives.Fluidsynth",
-    "version": "0.2.1-fluidsynth2.4.6",
-    "hash": "sha256-M5YcA5vwSABOz39WMy35wEiZ0Qkmtv6Om/tveYH67dA="
-  },
-  {
-    "pname": "Robust.Natives.Freetype",
-    "version": "0.2.1-freetype2.13.3",
-    "hash": "sha256-kSh5XbkYZm6QygkVZ3AyXbw7/57rPpXBLgvSGgBjHrs="
-  },
-  {
-    "pname": "Robust.Natives.Glfw",
-    "version": "0.2.1",
-    "hash": "sha256-aT3hgPrrgoiwrysTWluE57siQ8WF/wH9BLcTErORJgE="
-  },
-  {
-    "pname": "Robust.Natives.OpenAL",
-    "version": "0.2.1-openal1.24.3",
-    "hash": "sha256-YTv/uWovpVTF9/IM0IvAlIO0bZxt91MV7DtynJmXSYM="
-  },
-  {
-    "pname": "Robust.Natives.Sdl3",
-    "version": "0.1.3-sdl3.4.8",
-    "hash": "sha256-jPwa4krPM9I3zbYtWcs4JIOBDlolNKZSUfioo+X1c/k="
-  },
-  {
-    "pname": "Robust.Natives.Swnfd",
-    "version": "0.1.0",
-    "hash": "sha256-Qav0yDVQ30eV31Gz+oMXJvHQnP+XrOicakw4rb6hVus="
-  },
-  {
-    "pname": "Robust.Natives.Zstd",
-    "version": "0.1.1-zstd1.5.7",
-    "hash": "sha256-3Na821HUgGmqley8eBY/fZ1rM62Kr8fVE8Dg4h1LIwk="
-  },
-  {
-    "pname": "Robust.Shared.AuthLib",
-    "version": "0.1.2",
-    "hash": "sha256-ANaf6S0tsocsw37RJvk9d4LcvVQ0+1yO900iG1BLwe4="
-  },
-  {
-    "pname": "Serilog",
-    "version": "2.12.0",
-    "hash": "sha256-JD+ud+CFoLGdYGasTWKTxx5PYj2W5pBv2lMybBK7HVM="
-  },
-  {
-    "pname": "Serilog.Sinks.Console",
-    "version": "4.1.0",
-    "hash": "sha256-MXIj6YJ4GQbUS8553InMUZPPEfr8h33q2GtAhyu88+Y="
-  },
-  {
-    "pname": "Serilog.Sinks.File",
-    "version": "5.0.0",
-    "hash": "sha256-GKy9hwOdlu2W0Rw8LiPyEwus+sDtSOTl8a5l9uqz+SQ="
-  },
-  {
-    "pname": "SharpZstd.Interop",
-    "version": "1.5.2-beta2",
-    "hash": "sha256-Xkmf3Fui97lC5CROT6o1W0vD4EURrMh7RJQ+nS+VhYQ="
-  },
-  {
-    "pname": "SkiaSharp",
-    "version": "2.88.9",
-    "hash": "sha256-jZ/4nVXYJtrz9SBf6sYc/s0FxS7ReIYM4kMkrhZS+24="
-  },
-  {
-    "pname": "SkiaSharp.NativeAssets.Linux",
-    "version": "2.88.9",
-    "hash": "sha256-mQ/oBaqRR71WfS66mJCvcc3uKW7CNEHoPN2JilDbw/A="
-  },
-  {
-    "pname": "SkiaSharp.NativeAssets.macOS",
-    "version": "2.88.9",
-    "hash": "sha256-qvGuAmjXGjGKMzOPBvP9VWRVOICSGb7aNVejU0lLe/g="
-  },
-  {
-    "pname": "SkiaSharp.NativeAssets.WebAssembly",
-    "version": "2.88.9",
-    "hash": "sha256-vgFL4Pdy3O1RKBp+T9N3W4nkH9yurZ0suo8u3gPmmhY="
-  },
-  {
-    "pname": "SkiaSharp.NativeAssets.Win32",
-    "version": "2.88.9",
-    "hash": "sha256-kP5XM5GgwHGfNJfe4T2yO5NIZtiF71Ddp0pd1vG5V/4="
-  },
-  {
-    "pname": "SpaceWizards.Sodium",
-    "version": "0.2.1",
-    "hash": "sha256-1x10ZvfWf1VGQM87c3Hc7ue9ibhslA1P2zE29FylOhU="
-  },
-  {
-    "pname": "SpaceWizards.Sodium.Interop",
-    "version": "1.0.18-beta4",
-    "hash": "sha256-dvPwT6owmBRYZT3UhOd9xBWtVF4C2+Woa7t18Y+IqfA="
-  },
-  {
-    "pname": "Splat",
-    "version": "15.3.1",
-    "hash": "sha256-1MlkqywOtLr5TbQ+zAqzw0l92LK9+9h2+sJgmfV32RU="
-  },
-  {
-    "pname": "SQLitePCLRaw.bundle_e_sqlite3",
-    "version": "2.1.4",
-    "hash": "sha256-4IHC1KMcKOKHKLlf+/TIAVCQCdEDhPQw5+FUlujVDWo="
-  },
-  {
-    "pname": "SQLitePCLRaw.core",
-    "version": "2.1.4",
-    "hash": "sha256-jSI3SIE/HBLEvM+IzhfnAS0QU+JQzIokC/lGLNLvUyU="
-  },
-  {
-    "pname": "SQLitePCLRaw.lib.e_sqlite3",
-    "version": "2.1.4",
-    "hash": "sha256-dk7eEcw+lgpZuWdZn2794hQ6GHDeIfCRNGSysPUsiIY="
-  },
-  {
-    "pname": "SQLitePCLRaw.provider.e_sqlite3",
-    "version": "2.1.4",
-    "hash": "sha256-Zdj676VT6j6k9ZCL2hYVl4F8bi4TK/ldvQBPmW0oDi0="
-  },
-  {
-    "pname": "System.Net.Http.WinHttpHandler",
-    "version": "8.0.0",
-    "hash": "sha256-wSK5KtWvlDp8WLNddCmAM66uGyj9/KfJyCh8ht1PD1M="
-  },
-  {
-    "pname": "System.Reactive",
-    "version": "6.0.0",
-    "hash": "sha256-hXB18OsiUHSCmRF3unAfdUEcbXVbG6/nZxcyz13oe9Y="
-  },
-  {
-    "pname": "TerraFX.Interop.Windows",
-    "version": "10.0.26100.2",
-    "hash": "sha256-dIyetiPHgFg3cXN620ur3O/O3c+7Piw+KKzr88SlpHw="
-  },
-  {
-    "pname": "Tmds.DBus.Protocol",
-    "version": "0.20.0",
-    "hash": "sha256-CRW/tkgsuBiBJfRwou12ozRQsWhHDooeP88E5wWpWJw="
-  },
-  {
-    "pname": "YamlDotNet",
-    "version": "13.0.2",
-    "hash": "sha256-aCI7NH5iDAOcQJZNdyArt9ksqfrINreCzV7uFg3bNww="
-  }
-]
diff --git a/pkgs/by-name/sp/space-station-14-launcher/package.nix b/pkgs/by-name/sp/space-station-14-launcher/package.nix
deleted file mode 100644
index ab6285a08112..000000000000
--- a/pkgs/by-name/sp/space-station-14-launcher/package.nix
+++ /dev/null
@@ -1,137 +0,0 @@
-{
-  lib,
-  stdenv,
-  nix-update-script,
-  buildDotnetModule,
-  dotnetCorePackages,
-  fetchFromGitHub,
-  iconConvTools,
-  copyDesktopItems,
-  libx11,
-  libice,
-  libsm,
-  libxi,
-  libxcursor,
-  libxext,
-  libxrandr,
-  libGL,
-  freetype,
-  glib,
-  alsa-lib,
-  libjack2,
-  pipewire,
-  libpulseaudio,
-  at-spi2-atk,
-  at-spi2-core,
-  libxkbcommon,
-  wayland,
-  fontconfig,
-  dbus,
-  alsaSupport ? stdenv.hostPlatform.isLinux,
-  jackSupport ? stdenv.hostPlatform.isLinux,
-  pipewireSupport ? stdenv.hostPlatform.isLinux,
-  pulseaudioSupport ? stdenv.hostPlatform.isLinux,
-  soundfont-fluid,
-
-  # Path to set ROBUST_SOUNDFONT_OVERRIDE to, essentially the default soundfont used.
-  soundfont-path ? "${soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2",
-}:
-let
-  version = "0.40.3";
-  buildType = "Release";
-in
-buildDotnetModule {
-  inherit version buildType;
-
-  pname = "SS14.Launcher";
-
-  src = fetchFromGitHub {
-    owner = "space-wizards";
-    repo = "SS14.Launcher";
-    tag = "v${version}";
-    hash = "sha256-VFwL4OlEvtWDHvNP8meOlCWheK+J6jKyAwZlryMNRqg=";
-    fetchSubmodules = true;
-  };
-
-  _structuredAttrs = true;
-  strictDeps = true;
-
-  nugetDeps = ./deps.json;
-
-  passthru.updateScript = nix-update-script { };
-
-  projectFile = [
-    "SS14.Loader/SS14.Loader.csproj"
-    "SS14.Launcher/SS14.Launcher.csproj"
-  ];
-
-  dotnet-sdk = dotnetCorePackages.sdk_10_0;
-
-  executables = [ "SS14.Launcher" ];
-
-  dotnetFlags = [
-    "-p:FullRelease=true"
-    "-p:RobustILLink=true"
-    "-nologo"
-  ];
-
-  # Workaround to prevent buildDotnetModule from overriding assembly versions.
-  # If this is not done it will break Robust.LoaderApi when connecting to a server!
-  # I do not believe there is any way in nix (apart from overrideAttrs) to do this
-  preBuild = ''
-    version=""
-    versionForDotnet=""
-  '';
-
-  runtimeDeps = [
-    libGL
-    freetype
-    glib
-    libx11
-    libice
-    libsm
-    libxi
-    libxcursor
-    libxext
-    libxrandr
-    at-spi2-atk
-    at-spi2-core
-    libxkbcommon
-    wayland
-    fontconfig.lib
-    dbus
-  ]
-  ++ lib.optional alsaSupport alsa-lib
-  ++ lib.optional jackSupport libjack2
-  ++ lib.optional pipewireSupport pipewire
-  ++ lib.optional pulseaudioSupport libpulseaudio;
-
-  # ${soundfont-path} is escaped here:
-  # https://github.com/NixOS/nixpkgs/blob/d29975d32b1dc7fe91d5cb275d20f8f8aba399ad/pkgs/build-support/setup-hooks/make-wrapper.sh#L126C35-L126C45
-  # via https://www.gnu.org/software/bash/manual/html_node/Shell-Parameter-Expansion.html under ${parameter@operator}
-  makeWrapperArgs = [ "--set ROBUST_SOUNDFONT_OVERRIDE ${soundfont-path}" ];
-
-  nativeBuildInputs = [
-    iconConvTools
-    copyDesktopItems
-  ];
-
-  desktopItems = [ "PublishFiles/SS14.desktop" ];
-
-  postInstall = ''
-    mkdir -p $out/lib/SS14.Launcher/loader
-    cp -r SS14.Loader/bin/${buildType}/*/*/* $out/lib/SS14.Launcher/loader/
-
-    icoFileToHiColorTheme SS14.Launcher/Assets/icon.ico SS14 $out
-  '';
-
-  meta = {
-    description = "Launcher for Space Station 14, a multiplayer game about paranoia and disaster";
-    homepage = "https://spacestation14.com";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.coca ];
-    platforms = [ "x86_64-linux" ];
-    mainProgram = "SS14.Launcher";
-    teams = [ lib.teams.gaming ];
-  };
-}
diff --git a/pkgs/by-name/ss/ss14-launcher/deps.json b/pkgs/by-name/ss/ss14-launcher/deps.json
new file mode 100644
index 000000000000..297016604a97
--- /dev/null
+++ b/pkgs/by-name/ss/ss14-launcher/deps.json
@@ -0,0 +1,352 @@
+[
+  {
+    "pname": "Avalonia",
+    "version": "11.2.4",
+    "hash": "sha256-CcdWUxqd43A4KeY1K4T5M6R1M0zuwdwyd5Qh/BAlNT4="
+  },
+  {
+    "pname": "Avalonia.Angle.Windows.Natives",
+    "version": "2.1.22045.20230930",
+    "hash": "sha256-RxPcWUT3b/+R3Tu5E5ftpr5ppCLZrhm+OTsi0SwW3pc="
+  },
+  {
+    "pname": "Avalonia.BuildServices",
+    "version": "0.0.31",
+    "hash": "sha256-wgtodGf644CsUZEBIpFKcUjYHTbnu7mZmlr8uHIxeKA="
+  },
+  {
+    "pname": "Avalonia.Controls.ColorPicker",
+    "version": "11.2.4",
+    "hash": "sha256-21Wfb4p0dCevw8Iu/Fchngt1teAnBaxEWgiUpFkerTo="
+  },
+  {
+    "pname": "Avalonia.Controls.DataGrid",
+    "version": "11.2.4",
+    "hash": "sha256-fqQBKzHcL0CwuOQ90Gp+UUZZP9OQ9U6H41bvikxQJpo="
+  },
+  {
+    "pname": "Avalonia.Desktop",
+    "version": "11.2.4",
+    "hash": "sha256-WKTOx7RNSb0fOMg5Za4j+u9DwKXDqVzHwQCEXSm7TFo="
+  },
+  {
+    "pname": "Avalonia.Diagnostics",
+    "version": "11.2.4",
+    "hash": "sha256-MUSfRXeJ1bstO2rTqWWCQyVq2EpjM5b5bxe0KxVAEU4="
+  },
+  {
+    "pname": "Avalonia.FreeDesktop",
+    "version": "11.2.4",
+    "hash": "sha256-lw8YFXR/pn0awFvFW+OhjZ2LbHonL6zwqLIz+pQp+Sk="
+  },
+  {
+    "pname": "Avalonia.Markup.Xaml.Loader",
+    "version": "11.0.0",
+    "hash": "sha256-ZpKpPjPOhJWUiUinuR+Zvo/BSr86b5WpUqIunON1zns="
+  },
+  {
+    "pname": "Avalonia.Native",
+    "version": "11.2.4",
+    "hash": "sha256-MvxivGjYerXcr70JpWe9CCXO6MU9QQgCkmZfjZCFdJM="
+  },
+  {
+    "pname": "Avalonia.Remote.Protocol",
+    "version": "11.2.4",
+    "hash": "sha256-mKQVqtzxnZu6p64ZxIHXKSIw3AxAFjhmrxCc5/1VXfc="
+  },
+  {
+    "pname": "Avalonia.Skia",
+    "version": "11.2.4",
+    "hash": "sha256-82UQGuCl5hN5kdA3Uz7hptpNnG1EPlSB6k/a6XPSuXI="
+  },
+  {
+    "pname": "Avalonia.Themes.Simple",
+    "version": "11.2.4",
+    "hash": "sha256-rnF2/bzN8AuOFlsuekOxlu+uLI7n1kIAmC36FFXMKak="
+  },
+  {
+    "pname": "Avalonia.Win32",
+    "version": "11.2.4",
+    "hash": "sha256-LJSKiLbdof8qouQhN7pY1RkMOb09IiAu/nrJFR2OybY="
+  },
+  {
+    "pname": "Avalonia.X11",
+    "version": "11.2.4",
+    "hash": "sha256-qty8D2/HlZz/7MiEhuagjlKlooDoW3fow5yJY5oX4Uk="
+  },
+  {
+    "pname": "CodeHollow.FeedReader",
+    "version": "1.2.6",
+    "hash": "sha256-uw58N3j/ZsBmBaYeXrSwg6f4ObWChM2GduwAzmNDiak="
+  },
+  {
+    "pname": "Dapper",
+    "version": "2.0.123",
+    "hash": "sha256-Ic3pMHtq5jF94tPi8l5MFDGyLnEZYofcqxbH5yDLHZY="
+  },
+  {
+    "pname": "DynamicData",
+    "version": "8.4.1",
+    "hash": "sha256-r+haH5VlmZFJTEJ3UedsYybw+oddn/CSvfm6x7PrrQ4="
+  },
+  {
+    "pname": "Fody",
+    "version": "6.9.2",
+    "hash": "sha256-rQAVA3ybnZhbX/n5QaMEg0qbM2fKTOHcLLr84CQt1G0="
+  },
+  {
+    "pname": "HarfBuzzSharp",
+    "version": "7.3.0.3",
+    "hash": "sha256-1vDIcG1aVwVABOfzV09eAAbZLFJqibip9LaIx5k+JxM="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.Linux",
+    "version": "7.3.0.3",
+    "hash": "sha256-HW5r16wdlgDMbE/IfE5AQGDVFJ6TS6oipldfMztx+LM="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.macOS",
+    "version": "7.3.0.3",
+    "hash": "sha256-UpAVfRIYY8Wh8xD4wFjrXHiJcvlBLuc2Xdm15RwQ76w="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.WebAssembly",
+    "version": "7.3.0.3",
+    "hash": "sha256-jHrU70rOADAcsVfVfozU33t/5B5Tk0CurRTf4fVQe3I="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.Win32",
+    "version": "7.3.0.3",
+    "hash": "sha256-v/PeEfleJcx9tsEQAo5+7Q0XPNgBqiSLNnB2nnAGp+I="
+  },
+  {
+    "pname": "HotAvalonia",
+    "version": "3.0.0",
+    "hash": "sha256-Y4XM1tvillcGh7Xa5ilDVIr7Inyod3fXPtu+d/LEay8="
+  },
+  {
+    "pname": "HotAvalonia.Core",
+    "version": "3.0.0",
+    "hash": "sha256-4yICwumuV1DenqjiJ6B4ULE++c6JWHcQSfdLXoNH618="
+  },
+  {
+    "pname": "HotAvalonia.Extensions",
+    "version": "3.0.0",
+    "hash": "sha256-nnn2uHkul8+73FtR3qpYA3knITG8TFKOWixmuFGAprM="
+  },
+  {
+    "pname": "HotAvalonia.Fody",
+    "version": "3.0.0",
+    "hash": "sha256-5lLLAakzPRc8HKnabMmp7Vg9zfxHxzYgR926IPeFH0A="
+  },
+  {
+    "pname": "JetBrains.Annotations",
+    "version": "2023.2.0-eap3",
+    "hash": "sha256-s+SCNDcc8ZHFQXwXte0dfI9NOmqFUQK2IjBA0atT04k="
+  },
+  {
+    "pname": "libsodium",
+    "version": "1.0.20.1",
+    "hash": "sha256-wd/z31FRbcaVGrogSNVjefEYWjNxTGzQd04DOlY1PFE="
+  },
+  {
+    "pname": "Linguini.Bundle",
+    "version": "0.8.1",
+    "hash": "sha256-SirB65XjhxBkS+OERZP1e+6l2xZl9DFLz2ST5k2x9tw="
+  },
+  {
+    "pname": "Linguini.Shared",
+    "version": "0.8.0",
+    "hash": "sha256-BnCgq61zLy6MMG6gNnZiIOjJNy/So1DPUsdR83m5ACM="
+  },
+  {
+    "pname": "Linguini.Syntax",
+    "version": "0.8.0",
+    "hash": "sha256-x5PIdYJVCvIJxsDRP0GZ1PUbAPJl6K4i+K/LNpNE1D0="
+  },
+  {
+    "pname": "MicroCom.Runtime",
+    "version": "0.11.0",
+    "hash": "sha256-VdwpP5fsclvNqJuppaOvwEwv2ofnAI5ZSz2V+UEdLF0="
+  },
+  {
+    "pname": "Microsoft.Data.Sqlite.Core",
+    "version": "7.0.4",
+    "hash": "sha256-+8pB6kjwp5dNxKZ54zM7xqWSkzQYRiB8AIw2JBeSDlY="
+  },
+  {
+    "pname": "Microsoft.NET.ILLink.Tasks",
+    "version": "8.0.0",
+    "hash": "sha256-BAbtucZQvBgbiJ51UAL/Ilx+dz96LpWmfjnnNGlcw48="
+  },
+  {
+    "pname": "Microsoft.Toolkit.Mvvm",
+    "version": "7.1.2",
+    "hash": "sha256-JOxZGQGm1WPkIpIDurQnlYk+QgHxJLPguJfCQLJ8NEM="
+  },
+  {
+    "pname": "Mono.Posix.NETStandard",
+    "version": "1.0.0",
+    "hash": "sha256-/F61k7MY/fu2FcfW7CkyjuUroKwlYAXPQFVeDs1QknY="
+  },
+  {
+    "pname": "NSec.Cryptography",
+    "version": "25.4.0",
+    "hash": "sha256-jwsuS+Kp+sD31S41tTHv/zkFqnzxnGOEty2iZVmBb6E="
+  },
+  {
+    "pname": "Robust.Natives",
+    "version": "0.2.5",
+    "hash": "sha256-XHTGa14j5A/rycs7Y7iEOmDFpbyG8abVH0pBYmvtk00="
+  },
+  {
+    "pname": "Robust.Natives.Angle",
+    "version": "0.1.1-chromium4758",
+    "hash": "sha256-UGVYx1AZ0K/vzApEshxNQinx7jg43WAMB1lf0yRtnis="
+  },
+  {
+    "pname": "Robust.Natives.Fluidsynth",
+    "version": "0.2.1-fluidsynth2.4.6",
+    "hash": "sha256-M5YcA5vwSABOz39WMy35wEiZ0Qkmtv6Om/tveYH67dA="
+  },
+  {
+    "pname": "Robust.Natives.Freetype",
+    "version": "0.2.1-freetype2.13.3",
+    "hash": "sha256-kSh5XbkYZm6QygkVZ3AyXbw7/57rPpXBLgvSGgBjHrs="
+  },
+  {
+    "pname": "Robust.Natives.Glfw",
+    "version": "0.2.1",
+    "hash": "sha256-aT3hgPrrgoiwrysTWluE57siQ8WF/wH9BLcTErORJgE="
+  },
+  {
+    "pname": "Robust.Natives.OpenAL",
+    "version": "0.2.1-openal1.24.3",
+    "hash": "sha256-YTv/uWovpVTF9/IM0IvAlIO0bZxt91MV7DtynJmXSYM="
+  },
+  {
+    "pname": "Robust.Natives.Sdl3",
+    "version": "0.1.3-sdl3.4.8",
+    "hash": "sha256-jPwa4krPM9I3zbYtWcs4JIOBDlolNKZSUfioo+X1c/k="
+  },
+  {
+    "pname": "Robust.Natives.Swnfd",
+    "version": "0.1.0",
+    "hash": "sha256-Qav0yDVQ30eV31Gz+oMXJvHQnP+XrOicakw4rb6hVus="
+  },
+  {
+    "pname": "Robust.Natives.Zstd",
+    "version": "0.1.1-zstd1.5.7",
+    "hash": "sha256-3Na821HUgGmqley8eBY/fZ1rM62Kr8fVE8Dg4h1LIwk="
+  },
+  {
+    "pname": "Robust.Shared.AuthLib",
+    "version": "0.1.2",
+    "hash": "sha256-ANaf6S0tsocsw37RJvk9d4LcvVQ0+1yO900iG1BLwe4="
+  },
+  {
+    "pname": "Serilog",
+    "version": "2.12.0",
+    "hash": "sha256-JD+ud+CFoLGdYGasTWKTxx5PYj2W5pBv2lMybBK7HVM="
+  },
+  {
+    "pname": "Serilog.Sinks.Console",
+    "version": "4.1.0",
+    "hash": "sha256-MXIj6YJ4GQbUS8553InMUZPPEfr8h33q2GtAhyu88+Y="
+  },
+  {
+    "pname": "Serilog.Sinks.File",
+    "version": "5.0.0",
+    "hash": "sha256-GKy9hwOdlu2W0Rw8LiPyEwus+sDtSOTl8a5l9uqz+SQ="
+  },
+  {
+    "pname": "SharpZstd.Interop",
+    "version": "1.5.2-beta2",
+    "hash": "sha256-Xkmf3Fui97lC5CROT6o1W0vD4EURrMh7RJQ+nS+VhYQ="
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
+    "pname": "SpaceWizards.Sodium",
+    "version": "0.2.1",
+    "hash": "sha256-1x10ZvfWf1VGQM87c3Hc7ue9ibhslA1P2zE29FylOhU="
+  },
+  {
+    "pname": "SpaceWizards.Sodium.Interop",
+    "version": "1.0.18-beta4",
+    "hash": "sha256-dvPwT6owmBRYZT3UhOd9xBWtVF4C2+Woa7t18Y+IqfA="
+  },
+  {
+    "pname": "Splat",
+    "version": "15.3.1",
+    "hash": "sha256-1MlkqywOtLr5TbQ+zAqzw0l92LK9+9h2+sJgmfV32RU="
+  },
+  {
+    "pname": "SQLitePCLRaw.bundle_e_sqlite3",
+    "version": "2.1.4",
+    "hash": "sha256-4IHC1KMcKOKHKLlf+/TIAVCQCdEDhPQw5+FUlujVDWo="
+  },
+  {
+    "pname": "SQLitePCLRaw.core",
+    "version": "2.1.4",
+    "hash": "sha256-jSI3SIE/HBLEvM+IzhfnAS0QU+JQzIokC/lGLNLvUyU="
+  },
+  {
+    "pname": "SQLitePCLRaw.lib.e_sqlite3",
+    "version": "2.1.4",
+    "hash": "sha256-dk7eEcw+lgpZuWdZn2794hQ6GHDeIfCRNGSysPUsiIY="
+  },
+  {
+    "pname": "SQLitePCLRaw.provider.e_sqlite3",
+    "version": "2.1.4",
+    "hash": "sha256-Zdj676VT6j6k9ZCL2hYVl4F8bi4TK/ldvQBPmW0oDi0="
+  },
+  {
+    "pname": "System.Net.Http.WinHttpHandler",
+    "version": "8.0.0",
+    "hash": "sha256-wSK5KtWvlDp8WLNddCmAM66uGyj9/KfJyCh8ht1PD1M="
+  },
+  {
+    "pname": "System.Reactive",
+    "version": "6.0.0",
+    "hash": "sha256-hXB18OsiUHSCmRF3unAfdUEcbXVbG6/nZxcyz13oe9Y="
+  },
+  {
+    "pname": "TerraFX.Interop.Windows",
+    "version": "10.0.26100.2",
+    "hash": "sha256-dIyetiPHgFg3cXN620ur3O/O3c+7Piw+KKzr88SlpHw="
+  },
+  {
+    "pname": "Tmds.DBus.Protocol",
+    "version": "0.20.0",
+    "hash": "sha256-CRW/tkgsuBiBJfRwou12ozRQsWhHDooeP88E5wWpWJw="
+  },
+  {
+    "pname": "YamlDotNet",
+    "version": "13.0.2",
+    "hash": "sha256-aCI7NH5iDAOcQJZNdyArt9ksqfrINreCzV7uFg3bNww="
+  }
+]
diff --git a/pkgs/by-name/ss/ss14-launcher/package.nix b/pkgs/by-name/ss/ss14-launcher/package.nix
new file mode 100644
index 000000000000..4ad7022b74f0
--- /dev/null
+++ b/pkgs/by-name/ss/ss14-launcher/package.nix
@@ -0,0 +1,141 @@
+{
+  lib,
+  stdenv,
+  nix-update-script,
+  buildDotnetModule,
+  dotnetCorePackages,
+  fetchFromGitHub,
+  iconConvTools,
+  copyDesktopItems,
+  libx11,
+  libice,
+  libsm,
+  libxi,
+  libxcursor,
+  libxext,
+  libxrandr,
+  libGL,
+  freetype,
+  glib,
+  alsa-lib,
+  libjack2,
+  pipewire,
+  libpulseaudio,
+  at-spi2-atk,
+  at-spi2-core,
+  libxkbcommon,
+  wayland,
+  fontconfig,
+  dbus,
+  alsaSupport ? stdenv.hostPlatform.isLinux,
+  jackSupport ? stdenv.hostPlatform.isLinux,
+  pipewireSupport ? stdenv.hostPlatform.isLinux,
+  pulseaudioSupport ? stdenv.hostPlatform.isLinux,
+  soundfont-fluid,
+
+  # Path to set ROBUST_SOUNDFONT_OVERRIDE to, essentially the default soundfont used.
+  soundfont-path ? "${soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2",
+}:
+let
+  version = "0.40.3";
+  buildType = "Release";
+in
+buildDotnetModule {
+  inherit version buildType;
+
+  pname = "ss14-launcher";
+
+  src = fetchFromGitHub {
+    owner = "space-wizards";
+    repo = "SS14.Launcher";
+    tag = "v${version}";
+    hash = "sha256-VFwL4OlEvtWDHvNP8meOlCWheK+J6jKyAwZlryMNRqg=";
+    fetchSubmodules = true;
+  };
+
+  _structuredAttrs = true;
+  strictDeps = true;
+
+  nugetDeps = ./deps.json;
+
+  passthru.updateScript = nix-update-script { };
+
+  projectFile = [
+    "SS14.Loader/SS14.Loader.csproj"
+    "SS14.Launcher/SS14.Launcher.csproj"
+  ];
+
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+
+  executables = [ "SS14.Launcher" ];
+
+  dotnetFlags = [
+    "-p:FullRelease=true"
+    "-p:RobustILLink=true"
+    "-nologo"
+  ];
+
+  # Workaround to prevent buildDotnetModule from overriding assembly versions.
+  # If this is not done it will break Robust.LoaderApi when connecting to a server!
+  # I do not believe there is any way in nix (apart from overrideAttrs) to do this
+  preBuild = ''
+    version=""
+    versionForDotnet=""
+  '';
+
+  runtimeDeps = [
+    libGL
+    freetype
+    glib
+    libx11
+    libice
+    libsm
+    libxi
+    libxcursor
+    libxext
+    libxrandr
+    at-spi2-atk
+    at-spi2-core
+    libxkbcommon
+    wayland
+    fontconfig.lib
+    dbus
+  ]
+  ++ lib.optional alsaSupport alsa-lib
+  ++ lib.optional jackSupport libjack2
+  ++ lib.optional pipewireSupport pipewire
+  ++ lib.optional pulseaudioSupport libpulseaudio;
+
+  # ${soundfont-path} is escaped here:
+  # https://github.com/NixOS/nixpkgs/blob/d29975d32b1dc7fe91d5cb275d20f8f8aba399ad/pkgs/build-support/setup-hooks/make-wrapper.sh#L126C35-L126C45
+  # via https://www.gnu.org/software/bash/manual/html_node/Shell-Parameter-Expansion.html under ${parameter@operator}
+  makeWrapperArgs = [ "--set ROBUST_SOUNDFONT_OVERRIDE ${soundfont-path}" ];
+
+  nativeBuildInputs = [
+    iconConvTools
+    copyDesktopItems
+  ];
+
+  desktopItems = [ "PublishFiles/SS14.desktop" ];
+
+  preInstall = ''
+    dotnetInstallPath=$out/lib/SS14.Launcher
+  '';
+
+  postInstall = ''
+    mkdir -p $out/lib/SS14.Launcher/loader
+    cp -r SS14.Loader/bin/${buildType}/*/*/* $out/lib/SS14.Launcher/loader/
+
+    icoFileToHiColorTheme SS14.Launcher/Assets/icon.ico SS14 $out
+  '';
+
+  meta = {
+    description = "Launcher for Space Station 14, a multiplayer game about paranoia and disaster";
+    homepage = "https://spacestation14.com";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.coca ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "SS14.Launcher";
+    teams = [ lib.teams.gaming ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 09b0d7faf637..5513e4ef1c42 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2470,6 +2470,7 @@ mapAliases {
   sourcehut = throw "'sourcehut.*' has been removed due to being broken and unmaintained"; # Added 2025-06-15
   SP800-90B_EntropyAssessment = throw "'SP800-90B_EntropyAssessment' has been renamed to/replaced by 'sp800-90b-entropyassessment'"; # Converted to throw 2025-10-27
   space-orbit = throw "'space-orbit' has been removed because it is unmaintained; Debian upstream stopped tracking it in 2011."; # Added 2025-06-08
+  space-station-14-launcher = warnAlias "'space-station-14-launcher' has been renamed to 'ss14-launcher'" ss14-launcher; # Added 2026-10-21
   spacefm = throw "spacefm was dropped since it was unmaintained upstream."; # Added 2026-01-24
   spacevim = throw "'spacevim' has been removed due to being archived upstream."; # Added 2026-02-10
   SPAdes = throw "'SPAdes' has been renamed to/replaced by 'spades'"; # Converted to throw 2025-10-27
