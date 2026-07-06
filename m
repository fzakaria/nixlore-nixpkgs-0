From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openra: migrate to pkgs/by-name
Date: Mon, 06 Jul 2026 01:19:58 +0000
Message-ID: <538831.patch.9b9845f36deb@nixpkgs.nixlore.dev>
In-Reply-To: <538831@nixpkgs.nixlore.dev>
References: <538831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538831/commits/9b9845f36debdddb7ee6223e2d5e898f9a2c12f1
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openra/build-engine.nix       | 106 ++++++
 .../op/openra/engines/bleed/default.nix       |  10 +
 .../by-name/op/openra/engines/bleed/deps.json | 327 ++++++++++++++++++
 pkgs/by-name/op/openra/engines/default.nix    |  14 +
 .../op/openra/engines/release/default.nix     |   9 +
 .../op/openra/engines/release/deps.json       | 267 ++++++++++++++
 pkgs/by-name/op/openra/package.nix            |   4 +
 pkgs/by-name/op/openra/updater.nix            |  36 ++
 pkgs/by-name/op/openra/updater.sh             |  75 ++++
 pkgs/games/openra/build-engine.nix            | 106 ------
 pkgs/games/openra/default.nix                 |  13 -
 pkgs/games/openra/engines/bleed/default.nix   |  10 -
 pkgs/games/openra/engines/bleed/deps.json     | 327 ------------------
 pkgs/games/openra/engines/release/default.nix |   9 -
 pkgs/games/openra/engines/release/deps.json   | 267 --------------
 pkgs/games/openra/updater.nix                 |  36 --
 pkgs/games/openra/updater.sh                  |  75 ----
 pkgs/top-level/all-packages.nix               |   4 +-
 18 files changed, 849 insertions(+), 846 deletions(-)
 create mode 100644 pkgs/by-name/op/openra/build-engine.nix
 create mode 100644 pkgs/by-name/op/openra/engines/bleed/default.nix
 create mode 100644 pkgs/by-name/op/openra/engines/bleed/deps.json
 create mode 100644 pkgs/by-name/op/openra/engines/default.nix
 create mode 100644 pkgs/by-name/op/openra/engines/release/default.nix
 create mode 100644 pkgs/by-name/op/openra/engines/release/deps.json
 create mode 100644 pkgs/by-name/op/openra/package.nix
 create mode 100644 pkgs/by-name/op/openra/updater.nix
 create mode 100644 pkgs/by-name/op/openra/updater.sh
 delete mode 100644 pkgs/games/openra/build-engine.nix
 delete mode 100644 pkgs/games/openra/default.nix
 delete mode 100644 pkgs/games/openra/engines/bleed/default.nix
 delete mode 100644 pkgs/games/openra/engines/bleed/deps.json
 delete mode 100644 pkgs/games/openra/engines/release/default.nix
 delete mode 100644 pkgs/games/openra/engines/release/deps.json
 delete mode 100644 pkgs/games/openra/updater.nix
 delete mode 100644 pkgs/games/openra/updater.sh

diff --git a/pkgs/by-name/op/openra/build-engine.nix b/pkgs/by-name/op/openra/build-engine.nix
new file mode 100644
index 000000000000..7d03e94caa1f
--- /dev/null
+++ b/pkgs/by-name/op/openra/build-engine.nix
@@ -0,0 +1,106 @@
+{
+  lib,
+  buildDotnetModule,
+  dotnetCorePackages,
+  fetchFromGitHub,
+  SDL2,
+  freetype,
+  openal,
+  lua51Packages,
+  openRaUpdater,
+}:
+engine:
+
+let
+  pname = "openra-${engine.build}";
+  version = engine.version;
+  dotnet-sdk = engine.dotnet-sdk;
+in
+buildDotnetModule {
+  inherit pname version dotnet-sdk;
+
+  src = fetchFromGitHub {
+    owner = "OpenRA";
+    repo = "OpenRA";
+    rev = if lib.hasAttr "rev" engine then engine.rev else "${engine.build}-${engine.version}";
+    inherit (engine) hash;
+  };
+
+  passthru = {
+    updateScript = {
+      command = openRaUpdater engine;
+      supportedFeatures = [ "commit" ];
+    };
+  };
+
+  nugetDeps = engine.deps;
+
+  # Retarget from net6.0 to net8.0 (net6.0 is EOL)
+  postPatch = ''
+    substituteInPlace Directory.Build.props \
+      --replace-fail ">net6.0<" ">net8.0<"
+  '';
+
+  useAppHost = false;
+
+  dotnetFlags = [ "-p:Version=0.0.0.0" ]; # otherwise dotnet build complains, version is saved in VERSION file anyway
+
+  dotnetBuildFlags = [ "-p:TargetPlaform=unix-generic" ];
+  dotnetInstallFlags = [
+    "-p:TargetPlaform=unix-generic"
+    "-p:CopyGenericLauncher=True"
+    "-p:CopyCncDll=True"
+    "-p:CopyD2kDll=True"
+    "-p:UseAppHost=False"
+  ];
+
+  dontDotnetFixup = true;
+
+  # Microsoft.NET.Publish.targets(248,5): error MSB3021: Unable to copy file "[...]/Newtonsoft.Json.dll" to "[...]/Newtonsoft.Json.dll". Access to the path '[...]Newtonsoft.Json.dll' is denied. [/build/source/OpenRA.Mods.Cnc/OpenRA.Mods.Cnc.csproj]
+  enableParallelBuilding = false;
+
+  preBuild = ''
+    make VERSION=${engine.build}-${version} version
+  '';
+
+  postInstall = ''
+    # Create the file so that the install_data script will not attempt to download it.
+    # TODO: fetch the file and include it
+    touch './IP2LOCATION-LITE-DB1.IPV6.BIN.ZIP'
+
+    # Install all the asset data
+    (
+      . ./packaging/functions.sh
+      install_data . "$out/lib/${pname}" cnc d2k ra
+    )
+
+    # Replace precompiled libraries with links to native one.
+    # This is similar to configure-system-libraries.sh in the source repository
+    ln -s -f ${lua51Packages.lua}/lib/liblua.so $out/lib/${pname}/lua51.so
+    ln -s -f ${SDL2}/lib/libSDL2.so             $out/lib/${pname}/SDL2.so
+    ln -s -f ${openal}/lib/libopenal.so         $out/lib/${pname}/soft_oal.so
+    ln -s -f ${freetype}/lib/libfreetype.so     $out/lib/${pname}/freetype6.so
+  '';
+
+  postFixup = ''
+    (
+      . ./packaging/functions.sh
+      install_linux_shortcuts . "" "$out/lib/${pname}" "$out/.bin-unwrapped" "$out/share" "${version}" cnc d2k ra
+    )
+
+    # Create Nix wrappers to the application scripts which setup the needed environment
+    for bin in $(find $out/.bin-unwrapped -type f); do
+      makeWrapper "$bin" "$out/bin/$(basename "$bin")" \
+        --prefix "PATH" : "${lib.makeBinPath [ dotnet-sdk.runtime ]}"
+    done
+  '';
+
+  meta = {
+    description = "Open Source real-time strategy game engine for early Westwood games such as Command & Conquer: Red Alert. ${engine.build} version";
+    homepage = "https://www.openra.net/";
+    license = lib.licenses.gpl3;
+    maintainers = [ lib.maintainers.mdarocha ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "openra-ra";
+  };
+}
diff --git a/pkgs/by-name/op/openra/engines/bleed/default.nix b/pkgs/by-name/op/openra/engines/bleed/default.nix
new file mode 100644
index 000000000000..0c6e42ade287
--- /dev/null
+++ b/pkgs/by-name/op/openra/engines/bleed/default.nix
@@ -0,0 +1,10 @@
+{ buildOpenRAEngine, dotnetCorePackages }:
+
+buildOpenRAEngine {
+  build = "bleed";
+  version = "20250531";
+  rev = "9c8470d18e3d850583e64a5defc5d3492ba5055b";
+  hash = "sha256-LQSHMmjwNAdnoq16MNjjXyvuFy9o87eXrsdRFqmoV24=";
+  deps = ./deps.json;
+  dotnet-sdk = dotnetCorePackages.sdk_8_0-bin;
+}
diff --git a/pkgs/by-name/op/openra/engines/bleed/deps.json b/pkgs/by-name/op/openra/engines/bleed/deps.json
new file mode 100644
index 000000000000..06061c0bfcba
--- /dev/null
+++ b/pkgs/by-name/op/openra/engines/bleed/deps.json
@@ -0,0 +1,327 @@
+[
+  {
+    "pname": "DiscordRichPresence",
+    "version": "1.2.1.24",
+    "hash": "sha256-oRNrlF1/yK0QvrW2+48RsmSg9h9/pDIfA56/bpoHXFU="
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
+    "pname": "Microsoft.CodeCoverage",
+    "version": "17.12.0",
+    "hash": "sha256-lGjifppD0OBMBp28pjUfPipaeXg739n8cPhtHWoo5RE="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyModel",
+    "version": "9.0.0",
+    "hash": "sha256-xirwlMWM0hBqgTneQOGkZ8l45mHT08XuSSRIbprgq94="
+  },
+  {
+    "pname": "Microsoft.NET.Test.Sdk",
+    "version": "17.12.0",
+    "hash": "sha256-DKFEbhh2wPzahNeHdEoFig8tZh/LEVrFc5+zpT43Btg="
+  },
+  {
+    "pname": "Microsoft.NETCore.Platforms",
+    "version": "1.1.0",
+    "hash": "sha256-FeM40ktcObQJk4nMYShB61H/E8B7tIKfl9ObJ0IOcCM="
+  },
+  {
+    "pname": "Microsoft.NETCore.Platforms",
+    "version": "2.0.0",
+    "hash": "sha256-IEvBk6wUXSdyCnkj6tHahOJv290tVVT8tyemYcR0Yro="
+  },
+  {
+    "pname": "Microsoft.NETCore.Targets",
+    "version": "1.1.0",
+    "hash": "sha256-0AqQ2gMS8iNlYkrD+BxtIg7cXMnr9xZHtKAuN4bjfaQ="
+  },
+  {
+    "pname": "Microsoft.TestPlatform.ObjectModel",
+    "version": "17.12.0",
+    "hash": "sha256-3XBHBSuCxggAIlHXmKNQNlPqMqwFlM952Av6RrLw1/w="
+  },
+  {
+    "pname": "Microsoft.TestPlatform.TestHost",
+    "version": "17.12.0",
+    "hash": "sha256-rf8Sh0fQq44Sneuvs64unkkIHg8kOjDGWE35j9iLx5I="
+  },
+  {
+    "pname": "Microsoft.Win32.Registry",
+    "version": "4.5.0",
+    "hash": "sha256-WMBXsIb0DgPFPaFkNVxY9b9vcMxPqtgFgijKYMJfV/0="
+  },
+  {
+    "pname": "Mono.Nat",
+    "version": "3.0.4",
+    "hash": "sha256-NdOquU2NaKtCv0p1+eY6awjOBwwzf92CwAJ4Dgz2+4M="
+  },
+  {
+    "pname": "MP3Sharp",
+    "version": "1.0.5",
+    "hash": "sha256-26MNwfzzWqZaSXOicvu5gOpkeTx8N3IGK7K8I5oBBZI="
+  },
+  {
+    "pname": "Newtonsoft.Json",
+    "version": "13.0.1",
+    "hash": "sha256-K2tSVW4n4beRPzPu3rlVaBEMdGvWSv/3Q1fxaDh4Mjo="
+  },
+  {
+    "pname": "NuGet.CommandLine",
+    "version": "6.12.2",
+    "hash": "sha256-cGqYcL06GolruYUIhgdxykVDRk8l4sFUmFsfQffwaJw="
+  },
+  {
+    "pname": "NUnit",
+    "version": "4.3.2",
+    "hash": "sha256-0RWe8uFoxYp6qhPlDDEghOMcKJgyw2ybvEoAqBLebeE="
+  },
+  {
+    "pname": "NUnit.Console",
+    "version": "3.19.0",
+    "hash": "sha256-o8EGtKH9GIRHwmNLXF2JfK1SSMS8l8EOPziHuLZESSg="
+  },
+  {
+    "pname": "NUnit.ConsoleRunner",
+    "version": "3.19.0",
+    "hash": "sha256-FR6lemDmbsZtWlpFIZnOT+EfFC4NZ88W+CI7zcl1APE="
+  },
+  {
+    "pname": "NUnit.Extension.NUnitProjectLoader",
+    "version": "3.8.0",
+    "hash": "sha256-T7I8wFXX3LeVisbfU0PB4LMQ4nauh4d31Jq1WJ9Qg9Y="
+  },
+  {
+    "pname": "NUnit.Extension.NUnitV2Driver",
+    "version": "3.9.0",
+    "hash": "sha256-4FIaCrUNbSNoFUk1eatv09jU7balbDXYPKosynqLAJQ="
+  },
+  {
+    "pname": "NUnit.Extension.NUnitV2ResultWriter",
+    "version": "3.8.0",
+    "hash": "sha256-PHNyAevJPdh2lDAfD7v1kVs+znnH251DbnfhvaJf5d8="
+  },
+  {
+    "pname": "NUnit.Extension.TeamCityEventListener",
+    "version": "1.0.7",
+    "hash": "sha256-+mzefd62LYpV4GnPFOUF2s6m1MJ5kr7nhG29UNwXfsI="
+  },
+  {
+    "pname": "NUnit.Extension.VSProjectLoader",
+    "version": "3.9.0",
+    "hash": "sha256-lgrzdXH8UqSsMyWKL1jbEzcEkBL2fXwkrGx+lQKG1V8="
+  },
+  {
+    "pname": "NUnit3TestAdapter",
+    "version": "4.6.0",
+    "hash": "sha256-9Yav2fYhC4w0OgsyUwU4/5rDy4FVDTpKnWHuwl/uKJQ="
+  },
+  {
+    "pname": "NVorbis",
+    "version": "0.10.5",
+    "hash": "sha256-1DKSHcK+KcBiqVyuJH4SlVybcJ/TR4I9Ad/WihbFOHo="
+  },
+  {
+    "pname": "OpenRA-Eluant",
+    "version": "1.0.22",
+    "hash": "sha256-V5AelmuyrPzLVWx0PguFUvKljBMy0X7WJ7HMs0/Jiow="
+  },
+  {
+    "pname": "OpenRA-Freetype6",
+    "version": "1.0.11",
+    "hash": "sha256-IUfupIBlP0gp3O+zQqXzTR26aGjMKOYdMVEKOdmtYb0="
+  },
+  {
+    "pname": "OpenRA-FuzzyLogicLibrary",
+    "version": "1.0.1",
+    "hash": "sha256-NW5e5ywU8XUtVezB4lHQPc4mAK1zb3wnpSvrkAhawE4="
+  },
+  {
+    "pname": "OpenRA-OpenAL-CS",
+    "version": "1.0.22",
+    "hash": "sha256-LeBJX8ImpZCgJMAXz14qjgcl65dRU+yKokQHXVXDfRU="
+  },
+  {
+    "pname": "OpenRA-SDL2-CS",
+    "version": "1.0.42",
+    "hash": "sha256-9O+Bg7EW+zDvgnebCz1qpoyXjnRjwrKDkonkOitez0E="
+  },
+  {
+    "pname": "Pfim",
+    "version": "0.11.3",
+    "hash": "sha256-SNngIsloTjRymY64AGw+agXeG4U3kIgE+Pk8NqxMBO8="
+  },
+  {
+    "pname": "rix0rrr.BeaconLib",
+    "version": "1.0.2",
+    "hash": "sha256-pJx8BQ9KTR8coXSubUvotmMM0YaczLMh3NJsdOGJHjg="
+  },
+  {
+    "pname": "Roslynator.Analyzers",
+    "version": "4.13.0",
+    "hash": "sha256-ogNCpTOysyxrhl8JmD5yX5ofu/F0t/qeVuxRgXk3+fI="
+  },
+  {
+    "pname": "Roslynator.Formatting.Analyzers",
+    "version": "4.13.0",
+    "hash": "sha256-tAPQYSjG8GX/4gLsLptpl1YFyWA4CkmpeXesvb1dDDo="
+  },
+  {
+    "pname": "runtime.any.System.IO",
+    "version": "4.3.0",
+    "hash": "sha256-vej7ySRhyvM3pYh/ITMdC25ivSd0WLZAaIQbYj/6HVE="
+  },
+  {
+    "pname": "runtime.any.System.Reflection",
+    "version": "4.3.0",
+    "hash": "sha256-ns6f++lSA+bi1xXgmW1JkWFb2NaMD+w+YNTfMvyAiQk="
+  },
+  {
+    "pname": "runtime.any.System.Reflection.Primitives",
+    "version": "4.3.0",
+    "hash": "sha256-LkPXtiDQM3BcdYkAm5uSNOiz3uF4J45qpxn5aBiqNXQ="
+  },
+  {
+    "pname": "runtime.any.System.Runtime",
+    "version": "4.3.0",
+    "hash": "sha256-qwhNXBaJ1DtDkuRacgHwnZmOZ1u9q7N8j0cWOLYOELM="
+  },
+  {
+    "pname": "runtime.any.System.Text.Encoding",
+    "version": "4.3.0",
+    "hash": "sha256-Q18B9q26MkWZx68exUfQT30+0PGmpFlDgaF0TnaIGCs="
+  },
+  {
+    "pname": "runtime.any.System.Threading.Tasks",
+    "version": "4.3.0",
+    "hash": "sha256-agdOM0NXupfHbKAQzQT8XgbI9B8hVEh+a/2vqeHctg4="
+  },
+  {
+    "pname": "runtime.native.System",
+    "version": "4.3.0",
+    "hash": "sha256-ZBZaodnjvLXATWpXXakFgcy6P+gjhshFXmglrL5xD5Y="
+  },
+  {
+    "pname": "runtime.unix.System.Private.Uri",
+    "version": "4.3.0",
+    "hash": "sha256-c5tXWhE/fYbJVl9rXs0uHh3pTsg44YD1dJvyOA0WoMs="
+  },
+  {
+    "pname": "SharpZipLib",
+    "version": "1.4.2",
+    "hash": "sha256-/giVqikworG2XKqfN9uLyjUSXr35zBuZ2FX2r8X/WUY="
+  },
+  {
+    "pname": "StyleCop.Analyzers",
+    "version": "1.2.0-beta.556",
+    "hash": "sha256-97YYQcr5vZxTvi36608eUkA1wb6xllZQ7UcXbjrYIfU="
+  },
+  {
+    "pname": "StyleCop.Analyzers.Unstable",
+    "version": "1.2.0.556",
+    "hash": "sha256-aVop7a9r+X2RsZETgngBm3qQPEIiPBWgHzicGSTEymc="
+  },
+  {
+    "pname": "System.IO",
+    "version": "4.3.0",
+    "hash": "sha256-ruynQHekFP5wPrDiVyhNiRIXeZ/I9NpjK5pU+HPDiRY="
+  },
+  {
+    "pname": "System.IO.Pipelines",
+    "version": "9.0.0",
+    "hash": "sha256-vb0NrPjfEao3kfZ0tavp2J/29XnsQTJgXv3/qaAwwz0="
+  },
+  {
+    "pname": "System.Memory",
+    "version": "4.5.3",
+    "hash": "sha256-Cvl7RbRbRu9qKzeRBWjavUkseT2jhZBUWV1SPipUWFk="
+  },
+  {
+    "pname": "System.Private.Uri",
+    "version": "4.3.0",
+    "hash": "sha256-fVfgcoP4AVN1E5wHZbKBIOPYZ/xBeSIdsNF+bdukIRM="
+  },
+  {
+    "pname": "System.Reflection",
+    "version": "4.3.0",
+    "hash": "sha256-NQSZRpZLvtPWDlvmMIdGxcVuyUnw92ZURo0hXsEshXY="
+  },
+  {
+    "pname": "System.Reflection.Metadata",
+    "version": "1.6.0",
+    "hash": "sha256-JJfgaPav7UfEh4yRAQdGhLZF1brr0tUWPl6qmfNWq/E="
+  },
+  {
+    "pname": "System.Reflection.Primitives",
+    "version": "4.3.0",
+    "hash": "sha256-5ogwWB4vlQTl3jjk1xjniG2ozbFIjZTL9ug0usZQuBM="
+  },
+  {
+    "pname": "System.Runtime",
+    "version": "4.3.0",
+    "hash": "sha256-51813WXpBIsuA6fUtE5XaRQjcWdQ2/lmEokJt97u0Rg="
+  },
+  {
+    "pname": "System.Runtime.Loader",
+    "version": "4.3.0",
+    "hash": "sha256-syG1GTFjYbwX146BD/L7t55j+DZqpHDc6z28kdSNzx0="
+  },
+  {
+    "pname": "System.Security.AccessControl",
+    "version": "4.5.0",
+    "hash": "sha256-AFsKPb/nTk2/mqH/PYpaoI8PLsiKKimaXf+7Mb5VfPM="
+  },
+  {
+    "pname": "System.Security.Principal.Windows",
+    "version": "4.5.0",
+    "hash": "sha256-BkUYNguz0e4NJp1kkW7aJBn3dyH9STwB5N8XqnlCsmY="
+  },
+  {
+    "pname": "System.Text.Encoding",
+    "version": "4.3.0",
+    "hash": "sha256-GctHVGLZAa/rqkBNhsBGnsiWdKyv6VDubYpGkuOkBLg="
+  },
+  {
+    "pname": "System.Text.Encodings.Web",
+    "version": "9.0.0",
+    "hash": "sha256-WGaUklQEJywoGR2jtCEs5bxdvYu5SHaQchd6s4RE5x0="
+  },
+  {
+    "pname": "System.Text.Json",
+    "version": "9.0.0",
+    "hash": "sha256-aM5Dh4okLnDv940zmoFAzRmqZre83uQBtGOImJpoIqk="
+  },
+  {
+    "pname": "System.Threading.Channels",
+    "version": "9.0.0",
+    "hash": "sha256-depIorJqzjyWew0+aBRgbGh88KWivbp9RrtWZHFr+pI="
+  },
+  {
+    "pname": "System.Threading.Tasks",
+    "version": "4.3.0",
+    "hash": "sha256-Z5rXfJ1EXp3G32IKZGiZ6koMjRu0n8C1NGrwpdIen4w="
+  },
+  {
+    "pname": "System.ValueTuple",
+    "version": "4.5.0",
+    "hash": "sha256-niH6l2fU52vAzuBlwdQMw0OEoRS/7E1w5smBFoqSaAI="
+  },
+  {
+    "pname": "TagLibSharp",
+    "version": "2.3.0",
+    "hash": "sha256-PD9bVZiPaeC8hNx2D+uDUf701cCaMi2IRi5oPTNN+/w="
+  }
+]
diff --git a/pkgs/by-name/op/openra/engines/default.nix b/pkgs/by-name/op/openra/engines/default.nix
new file mode 100644
index 000000000000..877b96287d99
--- /dev/null
+++ b/pkgs/by-name/op/openra/engines/default.nix
@@ -0,0 +1,14 @@
+{
+  callPackage,
+}:
+let
+  openRaUpdater = callPackage ../updater.nix { };
+  buildOpenRAEngine = callPackage ../build-engine.nix { inherit openRaUpdater; };
+  callPackage' = path: callPackage path { inherit buildOpenRAEngine; };
+in
+{
+  engines = {
+    release = callPackage' ./release;
+    bleed = callPackage' ./bleed;
+  };
+}
diff --git a/pkgs/by-name/op/openra/engines/release/default.nix b/pkgs/by-name/op/openra/engines/release/default.nix
new file mode 100644
index 000000000000..9c30d3d0bba6
--- /dev/null
+++ b/pkgs/by-name/op/openra/engines/release/default.nix
@@ -0,0 +1,9 @@
+{ buildOpenRAEngine, dotnetCorePackages }:
+
+buildOpenRAEngine {
+  build = "release";
+  version = "20250330";
+  hash = "sha256-chWkzn/NLZh2gOua9kE0ubRGjGCC0LvtZSWHBgXKqHw=";
+  deps = ./deps.json;
+  dotnet-sdk = dotnetCorePackages.sdk_8_0;
+}
diff --git a/pkgs/by-name/op/openra/engines/release/deps.json b/pkgs/by-name/op/openra/engines/release/deps.json
new file mode 100644
index 000000000000..13e984edaf9c
--- /dev/null
+++ b/pkgs/by-name/op/openra/engines/release/deps.json
@@ -0,0 +1,267 @@
+[
+  {
+    "pname": "DiscordRichPresence",
+    "version": "1.2.1.24",
+    "hash": "sha256-oRNrlF1/yK0QvrW2+48RsmSg9h9/pDIfA56/bpoHXFU="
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
+    "pname": "Microsoft.Extensions.DependencyModel",
+    "version": "6.0.2",
+    "hash": "sha256-WVM/gshGie1J9q5l3YWRzrPWYlVvX6ISI+SiVMoPp5o="
+  },
+  {
+    "pname": "Microsoft.NETCore.Platforms",
+    "version": "1.1.0",
+    "hash": "sha256-FeM40ktcObQJk4nMYShB61H/E8B7tIKfl9ObJ0IOcCM="
+  },
+  {
+    "pname": "Microsoft.NETCore.Platforms",
+    "version": "5.0.0",
+    "hash": "sha256-LIcg1StDcQLPOABp4JRXIs837d7z0ia6+++3SF3jl1c="
+  },
+  {
+    "pname": "Microsoft.NETCore.Targets",
+    "version": "1.1.0",
+    "hash": "sha256-0AqQ2gMS8iNlYkrD+BxtIg7cXMnr9xZHtKAuN4bjfaQ="
+  },
+  {
+    "pname": "Microsoft.Win32.Registry",
+    "version": "5.0.0",
+    "hash": "sha256-9kylPGfKZc58yFqNKa77stomcoNnMeERXozWJzDcUIA="
+  },
+  {
+    "pname": "Mono.Nat",
+    "version": "3.0.4",
+    "hash": "sha256-NdOquU2NaKtCv0p1+eY6awjOBwwzf92CwAJ4Dgz2+4M="
+  },
+  {
+    "pname": "MP3Sharp",
+    "version": "1.0.5",
+    "hash": "sha256-26MNwfzzWqZaSXOicvu5gOpkeTx8N3IGK7K8I5oBBZI="
+  },
+  {
+    "pname": "Newtonsoft.Json",
+    "version": "13.0.1",
+    "hash": "sha256-K2tSVW4n4beRPzPu3rlVaBEMdGvWSv/3Q1fxaDh4Mjo="
+  },
+  {
+    "pname": "NuGet.CommandLine",
+    "version": "6.12.1",
+    "hash": "sha256-njbhGPbi3SwBNPdIZ6Zcb5OoeNRziN/UFbVwvO7jnvM="
+  },
+  {
+    "pname": "NVorbis",
+    "version": "0.10.5",
+    "hash": "sha256-1DKSHcK+KcBiqVyuJH4SlVybcJ/TR4I9Ad/WihbFOHo="
+  },
+  {
+    "pname": "OpenRA-Eluant",
+    "version": "1.0.22",
+    "hash": "sha256-V5AelmuyrPzLVWx0PguFUvKljBMy0X7WJ7HMs0/Jiow="
+  },
+  {
+    "pname": "OpenRA-Freetype6",
+    "version": "1.0.11",
+    "hash": "sha256-IUfupIBlP0gp3O+zQqXzTR26aGjMKOYdMVEKOdmtYb0="
+  },
+  {
+    "pname": "OpenRA-FuzzyLogicLibrary",
+    "version": "1.0.1",
+    "hash": "sha256-NW5e5ywU8XUtVezB4lHQPc4mAK1zb3wnpSvrkAhawE4="
+  },
+  {
+    "pname": "OpenRA-OpenAL-CS",
+    "version": "1.0.22",
+    "hash": "sha256-LeBJX8ImpZCgJMAXz14qjgcl65dRU+yKokQHXVXDfRU="
+  },
+  {
+    "pname": "OpenRA-SDL2-CS",
+    "version": "1.0.42",
+    "hash": "sha256-9O+Bg7EW+zDvgnebCz1qpoyXjnRjwrKDkonkOitez0E="
+  },
+  {
+    "pname": "Pfim",
+    "version": "0.11.3",
+    "hash": "sha256-SNngIsloTjRymY64AGw+agXeG4U3kIgE+Pk8NqxMBO8="
+  },
+  {
+    "pname": "rix0rrr.BeaconLib",
+    "version": "1.0.2",
+    "hash": "sha256-pJx8BQ9KTR8coXSubUvotmMM0YaczLMh3NJsdOGJHjg="
+  },
+  {
+    "pname": "Roslynator.Analyzers",
+    "version": "4.2.0",
+    "hash": "sha256-V2PIyTIM7qb8uJFBhfZ2R2+kbq8Cl9crBv/m+FBFFdk="
+  },
+  {
+    "pname": "Roslynator.Formatting.Analyzers",
+    "version": "4.2.0",
+    "hash": "sha256-fLY9WmWb3mJbmewiPaXqU5wim3IMew5A1t6ZPlMPEas="
+  },
+  {
+    "pname": "runtime.any.System.IO",
+    "version": "4.3.0",
+    "hash": "sha256-vej7ySRhyvM3pYh/ITMdC25ivSd0WLZAaIQbYj/6HVE="
+  },
+  {
+    "pname": "runtime.any.System.Reflection",
+    "version": "4.3.0",
+    "hash": "sha256-ns6f++lSA+bi1xXgmW1JkWFb2NaMD+w+YNTfMvyAiQk="
+  },
+  {
+    "pname": "runtime.any.System.Reflection.Primitives",
+    "version": "4.3.0",
+    "hash": "sha256-LkPXtiDQM3BcdYkAm5uSNOiz3uF4J45qpxn5aBiqNXQ="
+  },
+  {
+    "pname": "runtime.any.System.Runtime",
+    "version": "4.3.0",
+    "hash": "sha256-qwhNXBaJ1DtDkuRacgHwnZmOZ1u9q7N8j0cWOLYOELM="
+  },
+  {
+    "pname": "runtime.any.System.Text.Encoding",
+    "version": "4.3.0",
+    "hash": "sha256-Q18B9q26MkWZx68exUfQT30+0PGmpFlDgaF0TnaIGCs="
+  },
+  {
+    "pname": "runtime.any.System.Threading.Tasks",
+    "version": "4.3.0",
+    "hash": "sha256-agdOM0NXupfHbKAQzQT8XgbI9B8hVEh+a/2vqeHctg4="
+  },
+  {
+    "pname": "runtime.native.System",
+    "version": "4.3.0",
+    "hash": "sha256-ZBZaodnjvLXATWpXXakFgcy6P+gjhshFXmglrL5xD5Y="
+  },
+  {
+    "pname": "runtime.unix.System.Private.Uri",
+    "version": "4.3.0",
+    "hash": "sha256-c5tXWhE/fYbJVl9rXs0uHh3pTsg44YD1dJvyOA0WoMs="
+  },
+  {
+    "pname": "SharpZipLib",
+    "version": "1.4.2",
+    "hash": "sha256-/giVqikworG2XKqfN9uLyjUSXr35zBuZ2FX2r8X/WUY="
+  },
+  {
+    "pname": "StyleCop.Analyzers",
+    "version": "1.2.0-beta.435",
+    "hash": "sha256-XufJWNfjDQvw3LJhIf6nHFJOfAla3wfPFLoRsRX4OTY="
+  },
+  {
+    "pname": "StyleCop.Analyzers.Unstable",
+    "version": "1.2.0.435",
+    "hash": "sha256-sKb7IwKT+Yb1L/Mh8ZFyGMU63W7C+SCsECkx4YmCZMs="
+  },
+  {
+    "pname": "System.Buffers",
+    "version": "4.5.1",
+    "hash": "sha256-wws90sfi9M7kuCPWkv1CEYMJtCqx9QB/kj0ymlsNaxI="
+  },
+  {
+    "pname": "System.IO",
+    "version": "4.3.0",
+    "hash": "sha256-ruynQHekFP5wPrDiVyhNiRIXeZ/I9NpjK5pU+HPDiRY="
+  },
+  {
+    "pname": "System.Memory",
+    "version": "4.5.3",
+    "hash": "sha256-Cvl7RbRbRu9qKzeRBWjavUkseT2jhZBUWV1SPipUWFk="
+  },
+  {
+    "pname": "System.Memory",
+    "version": "4.5.4",
+    "hash": "sha256-3sCEfzO4gj5CYGctl9ZXQRRhwAraMQfse7yzKoRe65E="
+  },
+  {
+    "pname": "System.Private.Uri",
+    "version": "4.3.0",
+    "hash": "sha256-fVfgcoP4AVN1E5wHZbKBIOPYZ/xBeSIdsNF+bdukIRM="
+  },
+  {
+    "pname": "System.Reflection",
+    "version": "4.3.0",
+    "hash": "sha256-NQSZRpZLvtPWDlvmMIdGxcVuyUnw92ZURo0hXsEshXY="
+  },
+  {
+    "pname": "System.Reflection.Primitives",
+    "version": "4.3.0",
+    "hash": "sha256-5ogwWB4vlQTl3jjk1xjniG2ozbFIjZTL9ug0usZQuBM="
+  },
+  {
+    "pname": "System.Runtime",
+    "version": "4.3.0",
+    "hash": "sha256-51813WXpBIsuA6fUtE5XaRQjcWdQ2/lmEokJt97u0Rg="
+  },
+  {
+    "pname": "System.Runtime.CompilerServices.Unsafe",
+    "version": "6.0.0",
+    "hash": "sha256-bEG1PnDp7uKYz/OgLOWs3RWwQSVYm+AnPwVmAmcgp2I="
+  },
+  {
+    "pname": "System.Runtime.Loader",
+    "version": "4.3.0",
+    "hash": "sha256-syG1GTFjYbwX146BD/L7t55j+DZqpHDc6z28kdSNzx0="
+  },
+  {
+    "pname": "System.Security.AccessControl",
+    "version": "5.0.0",
+    "hash": "sha256-ueSG+Yn82evxyGBnE49N4D+ngODDXgornlBtQ3Omw54="
+  },
+  {
+    "pname": "System.Security.Principal.Windows",
+    "version": "5.0.0",
+    "hash": "sha256-CBOQwl9veFkrKK2oU8JFFEiKIh/p+aJO+q9Tc2Q/89Y="
+  },
+  {
+    "pname": "System.Text.Encoding",
+    "version": "4.3.0",
+    "hash": "sha256-GctHVGLZAa/rqkBNhsBGnsiWdKyv6VDubYpGkuOkBLg="
+  },
+  {
+    "pname": "System.Text.Encodings.Web",
+    "version": "6.0.1",
+    "hash": "sha256-l3oKwZStjew/ClSrDaVLyHDAExoP6Iwm6uqJSdI9YJo="
+  },
+  {
+    "pname": "System.Text.Json",
+    "version": "6.0.11",
+    "hash": "sha256-KsgOU3RvSN/Kc+my45K0eua4owQPZar81LVF2Kzupf0="
+  },
+  {
+    "pname": "System.Threading.Channels",
+    "version": "6.0.0",
+    "hash": "sha256-klGYnsyrjvXaGeqgfnMf/dTAMNtcHY+zM4Xh6v2JfuE="
+  },
+  {
+    "pname": "System.Threading.Tasks",
+    "version": "4.3.0",
+    "hash": "sha256-Z5rXfJ1EXp3G32IKZGiZ6koMjRu0n8C1NGrwpdIen4w="
+  },
+  {
+    "pname": "System.ValueTuple",
+    "version": "4.5.0",
+    "hash": "sha256-niH6l2fU52vAzuBlwdQMw0OEoRS/7E1w5smBFoqSaAI="
+  },
+  {
+    "pname": "TagLibSharp",
+    "version": "2.3.0",
+    "hash": "sha256-PD9bVZiPaeC8hNx2D+uDUf701cCaMi2IRi5oPTNN+/w="
+  }
+]
diff --git a/pkgs/by-name/op/openra/package.nix b/pkgs/by-name/op/openra/package.nix
new file mode 100644
index 000000000000..27b321a478d4
--- /dev/null
+++ b/pkgs/by-name/op/openra/package.nix
@@ -0,0 +1,4 @@
+{
+  openraPackages,
+}:
+openraPackages.engines.release
diff --git a/pkgs/by-name/op/openra/updater.nix b/pkgs/by-name/op/openra/updater.nix
new file mode 100644
index 000000000000..438e856b742b
--- /dev/null
+++ b/pkgs/by-name/op/openra/updater.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  writeShellApplication,
+  curl,
+  jq,
+  gnused,
+  nix,
+  nix-prefetch-github,
+  common-updater-scripts,
+}:
+engine:
+
+lib.getExe (writeShellApplication {
+  name = "openra-updater";
+  runtimeInputs = [
+    curl
+    jq
+    gnused
+    nix
+    nix-prefetch-github
+    common-updater-scripts
+  ];
+  runtimeEnv = {
+    build = engine.build;
+    currentVersion = engine.version;
+    currentRev = lib.optionalString (lib.hasAttr "rev" engine) engine.rev;
+  };
+  bashOptions = [
+    "errexit"
+    "errtrace"
+    "nounset"
+    "pipefail"
+  ];
+
+  text = lib.readFile ./updater.sh;
+})
diff --git a/pkgs/by-name/op/openra/updater.sh b/pkgs/by-name/op/openra/updater.sh
new file mode 100644
index 000000000000..d8b06d17c2e2
--- /dev/null
+++ b/pkgs/by-name/op/openra/updater.sh
@@ -0,0 +1,75 @@
+if [[ -z "${UPDATE_NIX_ATTR_PATH:-}" ]]; then
+    echo "Missing UPDATE_NIX_ATTR_PATH - make sure you use maintainers/scripts/update.nix to run this script!" 1>&2
+    exit 1
+fi
+
+attrPath="$UPDATE_NIX_ATTR_PATH"
+
+nixFilePath="$(pwd)/pkgs/by-name/op/openra/engines/$build/default.nix"
+if [[ ! -f "$nixFilePath" ]]; then
+    echo "$nixFilePath does not exist!" 1>&2
+    exit 1
+fi
+
+depsFilePath="$(pwd)/pkgs/by-name/op/openra/engines/$build/deps.json"
+if [[ ! -f "$depsFilePath" ]]; then
+    echo "$depsFilePath does not exist!" 1>&2
+    exit 1
+fi
+
+# if on bleed, update to the latest commit from the bleed branch
+# otherwise, check Github releases for releases with a matching prefix
+declare newVersion
+declare newHash
+if [[ "$build" == "bleed" ]]; then
+    prefetchResult=$(nix-prefetch-github OpenRA OpenRA --json --rev "$build")
+
+    newRev=$(echo "$prefetchResult" | jq -e -r '.rev')
+    if [[ "$currentRev" == "$newRev" ]]; then
+        echo "Already up to date!" 1>&2
+        echo "[]"
+        exit 0
+    fi
+
+    # update rev
+    sed -i -E 's#(rev = ").*(";)#\1'"$newRev"'\2#' "$nixFilePath"
+
+    # get new version based on commit date from github
+    newVersion=$(curl -s "https://api.github.com/repos/OpenRA/OpenRA/commits/$newRev" |\
+        jq -r '.commit.committer.date' |\
+        xargs -I{} date -d {} +%Y%m%d)
+
+    newHash=$(echo "$prefetchResult" | jq -e -r '.hash')
+else
+    newVersion=$(curl -s "https://api.github.com/repos/OpenRA/OpenRA/releases" |\
+    jq -r --arg prefix "$build" \
+      'first(.[] | select(.tag_name | startswith($prefix)) | .tag_name) | split("-")[1]')
+
+    if [[ "$currentVersion" == "$newVersion" ]]; then
+        echo "Already up to date!" 1>&2
+        echo "[]"
+        exit 0
+    fi
+
+    newHash=$(nix-prefetch-github OpenRA OpenRA --json --rev "$build-$newVersion" | jq -r '.hash')
+fi
+
+# update version
+sed -i -E 's#(version = ").*(";)#\1'"$newVersion"'\2#' "$nixFilePath"
+
+# update hash
+sed -i -E 's#(hash = ").*(";)#\1'"$newHash"'\2#' "$nixFilePath"
+
+# update deps.json by running the fetch-deps script
+# shellcheck disable=SC2091
+$(nix-build -A "$attrPath".fetch-deps --no-out-link) 1>&2
+
+# echo commit info, according to what maintainers/scripts/update.nix needs
+cat <<-EOF
+[{
+    "attrPath": "$attrPath",
+    "oldVersion": "$currentVersion",
+    "newVersion": "$newVersion",
+    "files": ["$nixFilePath", "$depsFilePath"]
+}]
+EOF
diff --git a/pkgs/games/openra/build-engine.nix b/pkgs/games/openra/build-engine.nix
deleted file mode 100644
index 7d03e94caa1f..000000000000
--- a/pkgs/games/openra/build-engine.nix
+++ /dev/null
@@ -1,106 +0,0 @@
-{
-  lib,
-  buildDotnetModule,
-  dotnetCorePackages,
-  fetchFromGitHub,
-  SDL2,
-  freetype,
-  openal,
-  lua51Packages,
-  openRaUpdater,
-}:
-engine:
-
-let
-  pname = "openra-${engine.build}";
-  version = engine.version;
-  dotnet-sdk = engine.dotnet-sdk;
-in
-buildDotnetModule {
-  inherit pname version dotnet-sdk;
-
-  src = fetchFromGitHub {
-    owner = "OpenRA";
-    repo = "OpenRA";
-    rev = if lib.hasAttr "rev" engine then engine.rev else "${engine.build}-${engine.version}";
-    inherit (engine) hash;
-  };
-
-  passthru = {
-    updateScript = {
-      command = openRaUpdater engine;
-      supportedFeatures = [ "commit" ];
-    };
-  };
-
-  nugetDeps = engine.deps;
-
-  # Retarget from net6.0 to net8.0 (net6.0 is EOL)
-  postPatch = ''
-    substituteInPlace Directory.Build.props \
-      --replace-fail ">net6.0<" ">net8.0<"
-  '';
-
-  useAppHost = false;
-
-  dotnetFlags = [ "-p:Version=0.0.0.0" ]; # otherwise dotnet build complains, version is saved in VERSION file anyway
-
-  dotnetBuildFlags = [ "-p:TargetPlaform=unix-generic" ];
-  dotnetInstallFlags = [
-    "-p:TargetPlaform=unix-generic"
-    "-p:CopyGenericLauncher=True"
-    "-p:CopyCncDll=True"
-    "-p:CopyD2kDll=True"
-    "-p:UseAppHost=False"
-  ];
-
-  dontDotnetFixup = true;
-
-  # Microsoft.NET.Publish.targets(248,5): error MSB3021: Unable to copy file "[...]/Newtonsoft.Json.dll" to "[...]/Newtonsoft.Json.dll". Access to the path '[...]Newtonsoft.Json.dll' is denied. [/build/source/OpenRA.Mods.Cnc/OpenRA.Mods.Cnc.csproj]
-  enableParallelBuilding = false;
-
-  preBuild = ''
-    make VERSION=${engine.build}-${version} version
-  '';
-
-  postInstall = ''
-    # Create the file so that the install_data script will not attempt to download it.
-    # TODO: fetch the file and include it
-    touch './IP2LOCATION-LITE-DB1.IPV6.BIN.ZIP'
-
-    # Install all the asset data
-    (
-      . ./packaging/functions.sh
-      install_data . "$out/lib/${pname}" cnc d2k ra
-    )
-
-    # Replace precompiled libraries with links to native one.
-    # This is similar to configure-system-libraries.sh in the source repository
-    ln -s -f ${lua51Packages.lua}/lib/liblua.so $out/lib/${pname}/lua51.so
-    ln -s -f ${SDL2}/lib/libSDL2.so             $out/lib/${pname}/SDL2.so
-    ln -s -f ${openal}/lib/libopenal.so         $out/lib/${pname}/soft_oal.so
-    ln -s -f ${freetype}/lib/libfreetype.so     $out/lib/${pname}/freetype6.so
-  '';
-
-  postFixup = ''
-    (
-      . ./packaging/functions.sh
-      install_linux_shortcuts . "" "$out/lib/${pname}" "$out/.bin-unwrapped" "$out/share" "${version}" cnc d2k ra
-    )
-
-    # Create Nix wrappers to the application scripts which setup the needed environment
-    for bin in $(find $out/.bin-unwrapped -type f); do
-      makeWrapper "$bin" "$out/bin/$(basename "$bin")" \
-        --prefix "PATH" : "${lib.makeBinPath [ dotnet-sdk.runtime ]}"
-    done
-  '';
-
-  meta = {
-    description = "Open Source real-time strategy game engine for early Westwood games such as Command & Conquer: Red Alert. ${engine.build} version";
-    homepage = "https://www.openra.net/";
-    license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.mdarocha ];
-    platforms = [ "x86_64-linux" ];
-    mainProgram = "openra-ra";
-  };
-}
diff --git a/pkgs/games/openra/default.nix b/pkgs/games/openra/default.nix
deleted file mode 100644
index a164013d3b8c..000000000000
--- a/pkgs/games/openra/default.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-{ callPackage }:
-
-let
-  openRaUpdater = callPackage ./updater.nix { };
-  buildOpenRAEngine = callPackage ./build-engine.nix { inherit openRaUpdater; };
-  callPackage' = path: callPackage path { inherit buildOpenRAEngine; };
-in
-{
-  engines = {
-    release = callPackage' ./engines/release;
-    bleed = callPackage' ./engines/bleed;
-  };
-}
diff --git a/pkgs/games/openra/engines/bleed/default.nix b/pkgs/games/openra/engines/bleed/default.nix
deleted file mode 100644
index 0c6e42ade287..000000000000
--- a/pkgs/games/openra/engines/bleed/default.nix
+++ /dev/null
@@ -1,10 +0,0 @@
-{ buildOpenRAEngine, dotnetCorePackages }:
-
-buildOpenRAEngine {
-  build = "bleed";
-  version = "20250531";
-  rev = "9c8470d18e3d850583e64a5defc5d3492ba5055b";
-  hash = "sha256-LQSHMmjwNAdnoq16MNjjXyvuFy9o87eXrsdRFqmoV24=";
-  deps = ./deps.json;
-  dotnet-sdk = dotnetCorePackages.sdk_8_0-bin;
-}
diff --git a/pkgs/games/openra/engines/bleed/deps.json b/pkgs/games/openra/engines/bleed/deps.json
deleted file mode 100644
index 06061c0bfcba..000000000000
--- a/pkgs/games/openra/engines/bleed/deps.json
+++ /dev/null
@@ -1,327 +0,0 @@
-[
-  {
-    "pname": "DiscordRichPresence",
-    "version": "1.2.1.24",
-    "hash": "sha256-oRNrlF1/yK0QvrW2+48RsmSg9h9/pDIfA56/bpoHXFU="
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
-    "pname": "Microsoft.CodeCoverage",
-    "version": "17.12.0",
-    "hash": "sha256-lGjifppD0OBMBp28pjUfPipaeXg739n8cPhtHWoo5RE="
-  },
-  {
-    "pname": "Microsoft.Extensions.DependencyModel",
-    "version": "9.0.0",
-    "hash": "sha256-xirwlMWM0hBqgTneQOGkZ8l45mHT08XuSSRIbprgq94="
-  },
-  {
-    "pname": "Microsoft.NET.Test.Sdk",
-    "version": "17.12.0",
-    "hash": "sha256-DKFEbhh2wPzahNeHdEoFig8tZh/LEVrFc5+zpT43Btg="
-  },
-  {
-    "pname": "Microsoft.NETCore.Platforms",
-    "version": "1.1.0",
-    "hash": "sha256-FeM40ktcObQJk4nMYShB61H/E8B7tIKfl9ObJ0IOcCM="
-  },
-  {
-    "pname": "Microsoft.NETCore.Platforms",
-    "version": "2.0.0",
-    "hash": "sha256-IEvBk6wUXSdyCnkj6tHahOJv290tVVT8tyemYcR0Yro="
-  },
-  {
-    "pname": "Microsoft.NETCore.Targets",
-    "version": "1.1.0",
-    "hash": "sha256-0AqQ2gMS8iNlYkrD+BxtIg7cXMnr9xZHtKAuN4bjfaQ="
-  },
-  {
-    "pname": "Microsoft.TestPlatform.ObjectModel",
-    "version": "17.12.0",
-    "hash": "sha256-3XBHBSuCxggAIlHXmKNQNlPqMqwFlM952Av6RrLw1/w="
-  },
-  {
-    "pname": "Microsoft.TestPlatform.TestHost",
-    "version": "17.12.0",
-    "hash": "sha256-rf8Sh0fQq44Sneuvs64unkkIHg8kOjDGWE35j9iLx5I="
-  },
-  {
-    "pname": "Microsoft.Win32.Registry",
-    "version": "4.5.0",
-    "hash": "sha256-WMBXsIb0DgPFPaFkNVxY9b9vcMxPqtgFgijKYMJfV/0="
-  },
-  {
-    "pname": "Mono.Nat",
-    "version": "3.0.4",
-    "hash": "sha256-NdOquU2NaKtCv0p1+eY6awjOBwwzf92CwAJ4Dgz2+4M="
-  },
-  {
-    "pname": "MP3Sharp",
-    "version": "1.0.5",
-    "hash": "sha256-26MNwfzzWqZaSXOicvu5gOpkeTx8N3IGK7K8I5oBBZI="
-  },
-  {
-    "pname": "Newtonsoft.Json",
-    "version": "13.0.1",
-    "hash": "sha256-K2tSVW4n4beRPzPu3rlVaBEMdGvWSv/3Q1fxaDh4Mjo="
-  },
-  {
-    "pname": "NuGet.CommandLine",
-    "version": "6.12.2",
-    "hash": "sha256-cGqYcL06GolruYUIhgdxykVDRk8l4sFUmFsfQffwaJw="
-  },
-  {
-    "pname": "NUnit",
-    "version": "4.3.2",
-    "hash": "sha256-0RWe8uFoxYp6qhPlDDEghOMcKJgyw2ybvEoAqBLebeE="
-  },
-  {
-    "pname": "NUnit.Console",
-    "version": "3.19.0",
-    "hash": "sha256-o8EGtKH9GIRHwmNLXF2JfK1SSMS8l8EOPziHuLZESSg="
-  },
-  {
-    "pname": "NUnit.ConsoleRunner",
-    "version": "3.19.0",
-    "hash": "sha256-FR6lemDmbsZtWlpFIZnOT+EfFC4NZ88W+CI7zcl1APE="
-  },
-  {
-    "pname": "NUnit.Extension.NUnitProjectLoader",
-    "version": "3.8.0",
-    "hash": "sha256-T7I8wFXX3LeVisbfU0PB4LMQ4nauh4d31Jq1WJ9Qg9Y="
-  },
-  {
-    "pname": "NUnit.Extension.NUnitV2Driver",
-    "version": "3.9.0",
-    "hash": "sha256-4FIaCrUNbSNoFUk1eatv09jU7balbDXYPKosynqLAJQ="
-  },
-  {
-    "pname": "NUnit.Extension.NUnitV2ResultWriter",
-    "version": "3.8.0",
-    "hash": "sha256-PHNyAevJPdh2lDAfD7v1kVs+znnH251DbnfhvaJf5d8="
-  },
-  {
-    "pname": "NUnit.Extension.TeamCityEventListener",
-    "version": "1.0.7",
-    "hash": "sha256-+mzefd62LYpV4GnPFOUF2s6m1MJ5kr7nhG29UNwXfsI="
-  },
-  {
-    "pname": "NUnit.Extension.VSProjectLoader",
-    "version": "3.9.0",
-    "hash": "sha256-lgrzdXH8UqSsMyWKL1jbEzcEkBL2fXwkrGx+lQKG1V8="
-  },
-  {
-    "pname": "NUnit3TestAdapter",
-    "version": "4.6.0",
-    "hash": "sha256-9Yav2fYhC4w0OgsyUwU4/5rDy4FVDTpKnWHuwl/uKJQ="
-  },
-  {
-    "pname": "NVorbis",
-    "version": "0.10.5",
-    "hash": "sha256-1DKSHcK+KcBiqVyuJH4SlVybcJ/TR4I9Ad/WihbFOHo="
-  },
-  {
-    "pname": "OpenRA-Eluant",
-    "version": "1.0.22",
-    "hash": "sha256-V5AelmuyrPzLVWx0PguFUvKljBMy0X7WJ7HMs0/Jiow="
-  },
-  {
-    "pname": "OpenRA-Freetype6",
-    "version": "1.0.11",
-    "hash": "sha256-IUfupIBlP0gp3O+zQqXzTR26aGjMKOYdMVEKOdmtYb0="
-  },
-  {
-    "pname": "OpenRA-FuzzyLogicLibrary",
-    "version": "1.0.1",
-    "hash": "sha256-NW5e5ywU8XUtVezB4lHQPc4mAK1zb3wnpSvrkAhawE4="
-  },
-  {
-    "pname": "OpenRA-OpenAL-CS",
-    "version": "1.0.22",
-    "hash": "sha256-LeBJX8ImpZCgJMAXz14qjgcl65dRU+yKokQHXVXDfRU="
-  },
-  {
-    "pname": "OpenRA-SDL2-CS",
-    "version": "1.0.42",
-    "hash": "sha256-9O+Bg7EW+zDvgnebCz1qpoyXjnRjwrKDkonkOitez0E="
-  },
-  {
-    "pname": "Pfim",
-    "version": "0.11.3",
-    "hash": "sha256-SNngIsloTjRymY64AGw+agXeG4U3kIgE+Pk8NqxMBO8="
-  },
-  {
-    "pname": "rix0rrr.BeaconLib",
-    "version": "1.0.2",
-    "hash": "sha256-pJx8BQ9KTR8coXSubUvotmMM0YaczLMh3NJsdOGJHjg="
-  },
-  {
-    "pname": "Roslynator.Analyzers",
-    "version": "4.13.0",
-    "hash": "sha256-ogNCpTOysyxrhl8JmD5yX5ofu/F0t/qeVuxRgXk3+fI="
-  },
-  {
-    "pname": "Roslynator.Formatting.Analyzers",
-    "version": "4.13.0",
-    "hash": "sha256-tAPQYSjG8GX/4gLsLptpl1YFyWA4CkmpeXesvb1dDDo="
-  },
-  {
-    "pname": "runtime.any.System.IO",
-    "version": "4.3.0",
-    "hash": "sha256-vej7ySRhyvM3pYh/ITMdC25ivSd0WLZAaIQbYj/6HVE="
-  },
-  {
-    "pname": "runtime.any.System.Reflection",
-    "version": "4.3.0",
-    "hash": "sha256-ns6f++lSA+bi1xXgmW1JkWFb2NaMD+w+YNTfMvyAiQk="
-  },
-  {
-    "pname": "runtime.any.System.Reflection.Primitives",
-    "version": "4.3.0",
-    "hash": "sha256-LkPXtiDQM3BcdYkAm5uSNOiz3uF4J45qpxn5aBiqNXQ="
-  },
-  {
-    "pname": "runtime.any.System.Runtime",
-    "version": "4.3.0",
-    "hash": "sha256-qwhNXBaJ1DtDkuRacgHwnZmOZ1u9q7N8j0cWOLYOELM="
-  },
-  {
-    "pname": "runtime.any.System.Text.Encoding",
-    "version": "4.3.0",
-    "hash": "sha256-Q18B9q26MkWZx68exUfQT30+0PGmpFlDgaF0TnaIGCs="
-  },
-  {
-    "pname": "runtime.any.System.Threading.Tasks",
-    "version": "4.3.0",
-    "hash": "sha256-agdOM0NXupfHbKAQzQT8XgbI9B8hVEh+a/2vqeHctg4="
-  },
-  {
-    "pname": "runtime.native.System",
-    "version": "4.3.0",
-    "hash": "sha256-ZBZaodnjvLXATWpXXakFgcy6P+gjhshFXmglrL5xD5Y="
-  },
-  {
-    "pname": "runtime.unix.System.Private.Uri",
-    "version": "4.3.0",
-    "hash": "sha256-c5tXWhE/fYbJVl9rXs0uHh3pTsg44YD1dJvyOA0WoMs="
-  },
-  {
-    "pname": "SharpZipLib",
-    "version": "1.4.2",
-    "hash": "sha256-/giVqikworG2XKqfN9uLyjUSXr35zBuZ2FX2r8X/WUY="
-  },
-  {
-    "pname": "StyleCop.Analyzers",
-    "version": "1.2.0-beta.556",
-    "hash": "sha256-97YYQcr5vZxTvi36608eUkA1wb6xllZQ7UcXbjrYIfU="
-  },
-  {
-    "pname": "StyleCop.Analyzers.Unstable",
-    "version": "1.2.0.556",
-    "hash": "sha256-aVop7a9r+X2RsZETgngBm3qQPEIiPBWgHzicGSTEymc="
-  },
-  {
-    "pname": "System.IO",
-    "version": "4.3.0",
-    "hash": "sha256-ruynQHekFP5wPrDiVyhNiRIXeZ/I9NpjK5pU+HPDiRY="
-  },
-  {
-    "pname": "System.IO.Pipelines",
-    "version": "9.0.0",
-    "hash": "sha256-vb0NrPjfEao3kfZ0tavp2J/29XnsQTJgXv3/qaAwwz0="
-  },
-  {
-    "pname": "System.Memory",
-    "version": "4.5.3",
-    "hash": "sha256-Cvl7RbRbRu9qKzeRBWjavUkseT2jhZBUWV1SPipUWFk="
-  },
-  {
-    "pname": "System.Private.Uri",
-    "version": "4.3.0",
-    "hash": "sha256-fVfgcoP4AVN1E5wHZbKBIOPYZ/xBeSIdsNF+bdukIRM="
-  },
-  {
-    "pname": "System.Reflection",
-    "version": "4.3.0",
-    "hash": "sha256-NQSZRpZLvtPWDlvmMIdGxcVuyUnw92ZURo0hXsEshXY="
-  },
-  {
-    "pname": "System.Reflection.Metadata",
-    "version": "1.6.0",
-    "hash": "sha256-JJfgaPav7UfEh4yRAQdGhLZF1brr0tUWPl6qmfNWq/E="
-  },
-  {
-    "pname": "System.Reflection.Primitives",
-    "version": "4.3.0",
-    "hash": "sha256-5ogwWB4vlQTl3jjk1xjniG2ozbFIjZTL9ug0usZQuBM="
-  },
-  {
-    "pname": "System.Runtime",
-    "version": "4.3.0",
-    "hash": "sha256-51813WXpBIsuA6fUtE5XaRQjcWdQ2/lmEokJt97u0Rg="
-  },
-  {
-    "pname": "System.Runtime.Loader",
-    "version": "4.3.0",
-    "hash": "sha256-syG1GTFjYbwX146BD/L7t55j+DZqpHDc6z28kdSNzx0="
-  },
-  {
-    "pname": "System.Security.AccessControl",
-    "version": "4.5.0",
-    "hash": "sha256-AFsKPb/nTk2/mqH/PYpaoI8PLsiKKimaXf+7Mb5VfPM="
-  },
-  {
-    "pname": "System.Security.Principal.Windows",
-    "version": "4.5.0",
-    "hash": "sha256-BkUYNguz0e4NJp1kkW7aJBn3dyH9STwB5N8XqnlCsmY="
-  },
-  {
-    "pname": "System.Text.Encoding",
-    "version": "4.3.0",
-    "hash": "sha256-GctHVGLZAa/rqkBNhsBGnsiWdKyv6VDubYpGkuOkBLg="
-  },
-  {
-    "pname": "System.Text.Encodings.Web",
-    "version": "9.0.0",
-    "hash": "sha256-WGaUklQEJywoGR2jtCEs5bxdvYu5SHaQchd6s4RE5x0="
-  },
-  {
-    "pname": "System.Text.Json",
-    "version": "9.0.0",
-    "hash": "sha256-aM5Dh4okLnDv940zmoFAzRmqZre83uQBtGOImJpoIqk="
-  },
-  {
-    "pname": "System.Threading.Channels",
-    "version": "9.0.0",
-    "hash": "sha256-depIorJqzjyWew0+aBRgbGh88KWivbp9RrtWZHFr+pI="
-  },
-  {
-    "pname": "System.Threading.Tasks",
-    "version": "4.3.0",
-    "hash": "sha256-Z5rXfJ1EXp3G32IKZGiZ6koMjRu0n8C1NGrwpdIen4w="
-  },
-  {
-    "pname": "System.ValueTuple",
-    "version": "4.5.0",
-    "hash": "sha256-niH6l2fU52vAzuBlwdQMw0OEoRS/7E1w5smBFoqSaAI="
-  },
-  {
-    "pname": "TagLibSharp",
-    "version": "2.3.0",
-    "hash": "sha256-PD9bVZiPaeC8hNx2D+uDUf701cCaMi2IRi5oPTNN+/w="
-  }
-]
diff --git a/pkgs/games/openra/engines/release/default.nix b/pkgs/games/openra/engines/release/default.nix
deleted file mode 100644
index 9c30d3d0bba6..000000000000
--- a/pkgs/games/openra/engines/release/default.nix
+++ /dev/null
@@ -1,9 +0,0 @@
-{ buildOpenRAEngine, dotnetCorePackages }:
-
-buildOpenRAEngine {
-  build = "release";
-  version = "20250330";
-  hash = "sha256-chWkzn/NLZh2gOua9kE0ubRGjGCC0LvtZSWHBgXKqHw=";
-  deps = ./deps.json;
-  dotnet-sdk = dotnetCorePackages.sdk_8_0;
-}
diff --git a/pkgs/games/openra/engines/release/deps.json b/pkgs/games/openra/engines/release/deps.json
deleted file mode 100644
index 13e984edaf9c..000000000000
--- a/pkgs/games/openra/engines/release/deps.json
+++ /dev/null
@@ -1,267 +0,0 @@
-[
-  {
-    "pname": "DiscordRichPresence",
-    "version": "1.2.1.24",
-    "hash": "sha256-oRNrlF1/yK0QvrW2+48RsmSg9h9/pDIfA56/bpoHXFU="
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
-    "pname": "Microsoft.Extensions.DependencyModel",
-    "version": "6.0.2",
-    "hash": "sha256-WVM/gshGie1J9q5l3YWRzrPWYlVvX6ISI+SiVMoPp5o="
-  },
-  {
-    "pname": "Microsoft.NETCore.Platforms",
-    "version": "1.1.0",
-    "hash": "sha256-FeM40ktcObQJk4nMYShB61H/E8B7tIKfl9ObJ0IOcCM="
-  },
-  {
-    "pname": "Microsoft.NETCore.Platforms",
-    "version": "5.0.0",
-    "hash": "sha256-LIcg1StDcQLPOABp4JRXIs837d7z0ia6+++3SF3jl1c="
-  },
-  {
-    "pname": "Microsoft.NETCore.Targets",
-    "version": "1.1.0",
-    "hash": "sha256-0AqQ2gMS8iNlYkrD+BxtIg7cXMnr9xZHtKAuN4bjfaQ="
-  },
-  {
-    "pname": "Microsoft.Win32.Registry",
-    "version": "5.0.0",
-    "hash": "sha256-9kylPGfKZc58yFqNKa77stomcoNnMeERXozWJzDcUIA="
-  },
-  {
-    "pname": "Mono.Nat",
-    "version": "3.0.4",
-    "hash": "sha256-NdOquU2NaKtCv0p1+eY6awjOBwwzf92CwAJ4Dgz2+4M="
-  },
-  {
-    "pname": "MP3Sharp",
-    "version": "1.0.5",
-    "hash": "sha256-26MNwfzzWqZaSXOicvu5gOpkeTx8N3IGK7K8I5oBBZI="
-  },
-  {
-    "pname": "Newtonsoft.Json",
-    "version": "13.0.1",
-    "hash": "sha256-K2tSVW4n4beRPzPu3rlVaBEMdGvWSv/3Q1fxaDh4Mjo="
-  },
-  {
-    "pname": "NuGet.CommandLine",
-    "version": "6.12.1",
-    "hash": "sha256-njbhGPbi3SwBNPdIZ6Zcb5OoeNRziN/UFbVwvO7jnvM="
-  },
-  {
-    "pname": "NVorbis",
-    "version": "0.10.5",
-    "hash": "sha256-1DKSHcK+KcBiqVyuJH4SlVybcJ/TR4I9Ad/WihbFOHo="
-  },
-  {
-    "pname": "OpenRA-Eluant",
-    "version": "1.0.22",
-    "hash": "sha256-V5AelmuyrPzLVWx0PguFUvKljBMy0X7WJ7HMs0/Jiow="
-  },
-  {
-    "pname": "OpenRA-Freetype6",
-    "version": "1.0.11",
-    "hash": "sha256-IUfupIBlP0gp3O+zQqXzTR26aGjMKOYdMVEKOdmtYb0="
-  },
-  {
-    "pname": "OpenRA-FuzzyLogicLibrary",
-    "version": "1.0.1",
-    "hash": "sha256-NW5e5ywU8XUtVezB4lHQPc4mAK1zb3wnpSvrkAhawE4="
-  },
-  {
-    "pname": "OpenRA-OpenAL-CS",
-    "version": "1.0.22",
-    "hash": "sha256-LeBJX8ImpZCgJMAXz14qjgcl65dRU+yKokQHXVXDfRU="
-  },
-  {
-    "pname": "OpenRA-SDL2-CS",
-    "version": "1.0.42",
-    "hash": "sha256-9O+Bg7EW+zDvgnebCz1qpoyXjnRjwrKDkonkOitez0E="
-  },
-  {
-    "pname": "Pfim",
-    "version": "0.11.3",
-    "hash": "sha256-SNngIsloTjRymY64AGw+agXeG4U3kIgE+Pk8NqxMBO8="
-  },
-  {
-    "pname": "rix0rrr.BeaconLib",
-    "version": "1.0.2",
-    "hash": "sha256-pJx8BQ9KTR8coXSubUvotmMM0YaczLMh3NJsdOGJHjg="
-  },
-  {
-    "pname": "Roslynator.Analyzers",
-    "version": "4.2.0",
-    "hash": "sha256-V2PIyTIM7qb8uJFBhfZ2R2+kbq8Cl9crBv/m+FBFFdk="
-  },
-  {
-    "pname": "Roslynator.Formatting.Analyzers",
-    "version": "4.2.0",
-    "hash": "sha256-fLY9WmWb3mJbmewiPaXqU5wim3IMew5A1t6ZPlMPEas="
-  },
-  {
-    "pname": "runtime.any.System.IO",
-    "version": "4.3.0",
-    "hash": "sha256-vej7ySRhyvM3pYh/ITMdC25ivSd0WLZAaIQbYj/6HVE="
-  },
-  {
-    "pname": "runtime.any.System.Reflection",
-    "version": "4.3.0",
-    "hash": "sha256-ns6f++lSA+bi1xXgmW1JkWFb2NaMD+w+YNTfMvyAiQk="
-  },
-  {
-    "pname": "runtime.any.System.Reflection.Primitives",
-    "version": "4.3.0",
-    "hash": "sha256-LkPXtiDQM3BcdYkAm5uSNOiz3uF4J45qpxn5aBiqNXQ="
-  },
-  {
-    "pname": "runtime.any.System.Runtime",
-    "version": "4.3.0",
-    "hash": "sha256-qwhNXBaJ1DtDkuRacgHwnZmOZ1u9q7N8j0cWOLYOELM="
-  },
-  {
-    "pname": "runtime.any.System.Text.Encoding",
-    "version": "4.3.0",
-    "hash": "sha256-Q18B9q26MkWZx68exUfQT30+0PGmpFlDgaF0TnaIGCs="
-  },
-  {
-    "pname": "runtime.any.System.Threading.Tasks",
-    "version": "4.3.0",
-    "hash": "sha256-agdOM0NXupfHbKAQzQT8XgbI9B8hVEh+a/2vqeHctg4="
-  },
-  {
-    "pname": "runtime.native.System",
-    "version": "4.3.0",
-    "hash": "sha256-ZBZaodnjvLXATWpXXakFgcy6P+gjhshFXmglrL5xD5Y="
-  },
-  {
-    "pname": "runtime.unix.System.Private.Uri",
-    "version": "4.3.0",
-    "hash": "sha256-c5tXWhE/fYbJVl9rXs0uHh3pTsg44YD1dJvyOA0WoMs="
-  },
-  {
-    "pname": "SharpZipLib",
-    "version": "1.4.2",
-    "hash": "sha256-/giVqikworG2XKqfN9uLyjUSXr35zBuZ2FX2r8X/WUY="
-  },
-  {
-    "pname": "StyleCop.Analyzers",
-    "version": "1.2.0-beta.435",
-    "hash": "sha256-XufJWNfjDQvw3LJhIf6nHFJOfAla3wfPFLoRsRX4OTY="
-  },
-  {
-    "pname": "StyleCop.Analyzers.Unstable",
-    "version": "1.2.0.435",
-    "hash": "sha256-sKb7IwKT+Yb1L/Mh8ZFyGMU63W7C+SCsECkx4YmCZMs="
-  },
-  {
-    "pname": "System.Buffers",
-    "version": "4.5.1",
-    "hash": "sha256-wws90sfi9M7kuCPWkv1CEYMJtCqx9QB/kj0ymlsNaxI="
-  },
-  {
-    "pname": "System.IO",
-    "version": "4.3.0",
-    "hash": "sha256-ruynQHekFP5wPrDiVyhNiRIXeZ/I9NpjK5pU+HPDiRY="
-  },
-  {
-    "pname": "System.Memory",
-    "version": "4.5.3",
-    "hash": "sha256-Cvl7RbRbRu9qKzeRBWjavUkseT2jhZBUWV1SPipUWFk="
-  },
-  {
-    "pname": "System.Memory",
-    "version": "4.5.4",
-    "hash": "sha256-3sCEfzO4gj5CYGctl9ZXQRRhwAraMQfse7yzKoRe65E="
-  },
-  {
-    "pname": "System.Private.Uri",
-    "version": "4.3.0",
-    "hash": "sha256-fVfgcoP4AVN1E5wHZbKBIOPYZ/xBeSIdsNF+bdukIRM="
-  },
-  {
-    "pname": "System.Reflection",
-    "version": "4.3.0",
-    "hash": "sha256-NQSZRpZLvtPWDlvmMIdGxcVuyUnw92ZURo0hXsEshXY="
-  },
-  {
-    "pname": "System.Reflection.Primitives",
-    "version": "4.3.0",
-    "hash": "sha256-5ogwWB4vlQTl3jjk1xjniG2ozbFIjZTL9ug0usZQuBM="
-  },
-  {
-    "pname": "System.Runtime",
-    "version": "4.3.0",
-    "hash": "sha256-51813WXpBIsuA6fUtE5XaRQjcWdQ2/lmEokJt97u0Rg="
-  },
-  {
-    "pname": "System.Runtime.CompilerServices.Unsafe",
-    "version": "6.0.0",
-    "hash": "sha256-bEG1PnDp7uKYz/OgLOWs3RWwQSVYm+AnPwVmAmcgp2I="
-  },
-  {
-    "pname": "System.Runtime.Loader",
-    "version": "4.3.0",
-    "hash": "sha256-syG1GTFjYbwX146BD/L7t55j+DZqpHDc6z28kdSNzx0="
-  },
-  {
-    "pname": "System.Security.AccessControl",
-    "version": "5.0.0",
-    "hash": "sha256-ueSG+Yn82evxyGBnE49N4D+ngODDXgornlBtQ3Omw54="
-  },
-  {
-    "pname": "System.Security.Principal.Windows",
-    "version": "5.0.0",
-    "hash": "sha256-CBOQwl9veFkrKK2oU8JFFEiKIh/p+aJO+q9Tc2Q/89Y="
-  },
-  {
-    "pname": "System.Text.Encoding",
-    "version": "4.3.0",
-    "hash": "sha256-GctHVGLZAa/rqkBNhsBGnsiWdKyv6VDubYpGkuOkBLg="
-  },
-  {
-    "pname": "System.Text.Encodings.Web",
-    "version": "6.0.1",
-    "hash": "sha256-l3oKwZStjew/ClSrDaVLyHDAExoP6Iwm6uqJSdI9YJo="
-  },
-  {
-    "pname": "System.Text.Json",
-    "version": "6.0.11",
-    "hash": "sha256-KsgOU3RvSN/Kc+my45K0eua4owQPZar81LVF2Kzupf0="
-  },
-  {
-    "pname": "System.Threading.Channels",
-    "version": "6.0.0",
-    "hash": "sha256-klGYnsyrjvXaGeqgfnMf/dTAMNtcHY+zM4Xh6v2JfuE="
-  },
-  {
-    "pname": "System.Threading.Tasks",
-    "version": "4.3.0",
-    "hash": "sha256-Z5rXfJ1EXp3G32IKZGiZ6koMjRu0n8C1NGrwpdIen4w="
-  },
-  {
-    "pname": "System.ValueTuple",
-    "version": "4.5.0",
-    "hash": "sha256-niH6l2fU52vAzuBlwdQMw0OEoRS/7E1w5smBFoqSaAI="
-  },
-  {
-    "pname": "TagLibSharp",
-    "version": "2.3.0",
-    "hash": "sha256-PD9bVZiPaeC8hNx2D+uDUf701cCaMi2IRi5oPTNN+/w="
-  }
-]
diff --git a/pkgs/games/openra/updater.nix b/pkgs/games/openra/updater.nix
deleted file mode 100644
index 438e856b742b..000000000000
--- a/pkgs/games/openra/updater.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  writeShellApplication,
-  curl,
-  jq,
-  gnused,
-  nix,
-  nix-prefetch-github,
-  common-updater-scripts,
-}:
-engine:
-
-lib.getExe (writeShellApplication {
-  name = "openra-updater";
-  runtimeInputs = [
-    curl
-    jq
-    gnused
-    nix
-    nix-prefetch-github
-    common-updater-scripts
-  ];
-  runtimeEnv = {
-    build = engine.build;
-    currentVersion = engine.version;
-    currentRev = lib.optionalString (lib.hasAttr "rev" engine) engine.rev;
-  };
-  bashOptions = [
-    "errexit"
-    "errtrace"
-    "nounset"
-    "pipefail"
-  ];
-
-  text = lib.readFile ./updater.sh;
-})
diff --git a/pkgs/games/openra/updater.sh b/pkgs/games/openra/updater.sh
deleted file mode 100644
index e353c254d10c..000000000000
--- a/pkgs/games/openra/updater.sh
+++ /dev/null
@@ -1,75 +0,0 @@
-if [[ -z "${UPDATE_NIX_ATTR_PATH:-}" ]]; then
-    echo "Missing UPDATE_NIX_ATTR_PATH - make sure you use mainters/scripts/update.nix to run this script!" 1>&2
-    exit 1
-fi
-
-attrPath="$UPDATE_NIX_ATTR_PATH"
-
-nixFilePath="$(pwd)/pkgs/games/openra/engines/$build/default.nix"
-if [[ ! -f "$nixFilePath" ]]; then
-    echo "$nixFilePath does not exist!" 1>&2
-    exit 1
-fi
-
-depsFilePath="$(pwd)/pkgs/games/openra/engines/$build/deps.json"
-if [[ ! -f "$depsFilePath" ]]; then
-    echo "$depsFilePath does not exist!" 1>&2
-    exit 1
-fi
-
-# if on bleed, update to the latest commit from the bleed branch
-# otherwise, check Github releases for releases with a matching prefix
-declare newVersion
-declare newHash
-if [[ "$build" == "bleed" ]]; then
-    prefetchResult=$(nix-prefetch-github OpenRA OpenRA --json --rev "$build")
-
-    newRev=$(echo "$prefetchResult" | jq -e -r '.rev')
-    if [[ "$currentRev" == "$newRev" ]]; then
-        echo "Already up to date!" 1>&2
-        echo "[]"
-        exit 0
-    fi
-
-    # update rev
-    sed -i -E 's#(rev = ").*(";)#\1'"$newRev"'\2#' "$nixFilePath"
-
-    # get new version based on commit date from github
-    newVersion=$(curl -s "https://api.github.com/repos/OpenRA/OpenRA/commits/$newRev" |\
-        jq -r '.commit.committer.date' |\
-        xargs -I{} date -d {} +%Y%m%d)
-
-    newHash=$(echo "$prefetchResult" | jq -e -r '.hash')
-else
-    newVersion=$(curl -s "https://api.github.com/repos/OpenRA/OpenRA/releases" |\
-    jq -r --arg prefix "$build" \
-      'first(.[] | select(.tag_name | startswith($prefix)) | .tag_name) | split("-")[1]')
-
-    if [[ "$currentVersion" == "$newVersion" ]]; then
-        echo "Already up to date!" 1>&2
-        echo "[]"
-        exit 0
-    fi
-
-    newHash=$(nix-prefetch-github OpenRA OpenRA --json --rev "$build-$newVersion" | jq -r '.hash')
-fi
-
-# update version
-sed -i -E 's#(version = ").*(";)#\1'"$newVersion"'\2#' "$nixFilePath"
-
-# update hash
-sed -i -E 's#(hash = ").*(";)#\1'"$newHash"'\2#' "$nixFilePath"
-
-# update deps.json by running the fetch-deps script
-# shellcheck disable=SC2091
-$(nix-build -A "$attrPath".fetch-deps --no-out-link) 1>&2
-
-# echo commit info, according to what maintainers/scripts/update.nix needs
-cat <<-EOF
-[{
-    "attrPath": "$attrPath",
-    "oldVersion": "$currentVersion",
-    "newVersion": "$newVersion",
-    "files": ["$nixFilePath", "$depsFilePath"]
-}]
-EOF
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 50b8184207a3..6a19fe76ab08 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10108,9 +10108,7 @@ with pkgs;
 
   openra_2019 = openraPackages_2019.engines.release;
 
-  openraPackages = recurseIntoAttrs (callPackage ../games/openra { });
-
-  openra = openraPackages.engines.release;
+  openraPackages = recurseIntoAttrs (callPackage ../by-name/op/openra/engines { });
 
   papermcServers = callPackages ../games/papermc { };
 
