From: =?utf-8?q?Quirin_Br=C3=A4ndli?= <qbraendli@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] novalist: init at 3.7.0
Date: Sat, 17 Oct 2026 19:55:53 +0000
Message-ID: <575378.patch.4b64fbb6765e@nixpkgs.nixlore.dev>
In-Reply-To: <575378@nixpkgs.nixlore.dev>
References: <575378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575378/commits/4b64fbb6765ef40ea4ba597a653bece2f48cf157
X-GitHub-Login: QF0xB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/no/novalist/deps.json   | 222 +++++++++++++++++++++++++++
 pkgs/by-name/no/novalist/package.nix | 159 +++++++++++++++++++
 2 files changed, 381 insertions(+)
 create mode 100644 pkgs/by-name/no/novalist/deps.json
 create mode 100644 pkgs/by-name/no/novalist/package.nix

diff --git a/pkgs/by-name/no/novalist/deps.json b/pkgs/by-name/no/novalist/deps.json
new file mode 100644
index 000000000000..5d1e78c6494d
--- /dev/null
+++ b/pkgs/by-name/no/novalist/deps.json
@@ -0,0 +1,222 @@
+[
+  {
+    "pname": "CommunityToolkit.Mvvm",
+    "version": "8.4.0",
+    "hash": "sha256-a0D550q+ffreU9Z+kQPdzJYPNaj1UjgyPofLzUg02ZI="
+  },
+  {
+    "pname": "Duende.IdentityModel",
+    "version": "8.1.0",
+    "hash": "sha256-b4mowvQKVPFzosHQUDqcnz+WdqtKDxuJWARgr4uZutQ="
+  },
+  {
+    "pname": "Duende.IdentityModel.OidcClient",
+    "version": "7.1.1",
+    "hash": "sha256-R8rJQ3p+UzpJfjtkQyjZlZYiIfGwI4HCqUzSeBRDX/A="
+  },
+  {
+    "pname": "libsodium",
+    "version": "1.0.22",
+    "hash": "sha256-9m6sMepBPB1dBotGreEdMpXIbsnWzSn/FYuljvUdtRo="
+  },
+  {
+    "pname": "Markdig",
+    "version": "1.1.3",
+    "hash": "sha256-NbAy/XovL7fFNvpxIqaBmdvNtKLghOGXcy+EoIIh/Bw="
+  },
+  {
+    "pname": "MessagePack",
+    "version": "2.5.303",
+    "hash": "sha256-GayjEcVaaipB9aFOx+GDT9IHui0bIs9/dhHThkU+Cc0="
+  },
+  {
+    "pname": "MessagePack.Annotations",
+    "version": "2.5.303",
+    "hash": "sha256-yjdhUaF6Rn/DjFACdXt5SxLrmUKnUK4DcnUNZLQqYh0="
+  },
+  {
+    "pname": "Microsoft.AspNetCore.Http.Connections.Client",
+    "version": "10.0.13",
+    "hash": "sha256-Qcp0r0rqHlxeUDc8Weafyr8LJNG5i6RI4ShaTJIrxqY="
+  },
+  {
+    "pname": "Microsoft.AspNetCore.SignalR.Client",
+    "version": "10.0.13",
+    "hash": "sha256-z6cvyvDfYCne4/LHadurxIpU8DNsg7blsTHOudFfaf8="
+  },
+  {
+    "pname": "Microsoft.AspNetCore.SignalR.Client.Core",
+    "version": "10.0.13",
+    "hash": "sha256-pMRFe+sH5P6Y7TR23OzPgD/Dmk4vXh2oJ99r+7M8AM4="
+  },
+  {
+    "pname": "Microsoft.AspNetCore.SignalR.Protocols.MessagePack",
+    "version": "10.0.13",
+    "hash": "sha256-5kvQPLF0Xj29UNLHvPhWAm/0+283+XYN0lw6+cm/VZs="
+  },
+  {
+    "pname": "Microsoft.Bcl.Cryptography",
+    "version": "10.0.2",
+    "hash": "sha256-+OYtcWsd1qZcEXadYeA4t6+pyADg1APQCxpKUtP002M="
+  },
+  {
+    "pname": "Microsoft.Data.Sqlite",
+    "version": "10.0.13",
+    "hash": "sha256-FcV73lQnXtMNEnOslpG8bZt+R8+9YSeM6ldRIf96zTo="
+  },
+  {
+    "pname": "Microsoft.Data.Sqlite.Core",
+    "version": "10.0.13",
+    "hash": "sha256-Zh5mlrNeiKXNzrGsIj2vowOlryfH34vuIhVsDdxe4Nc="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
+    "version": "8.0.2",
+    "hash": "sha256-UfLfEQAkXxDaVPC7foE/J3FVEXd31Pu6uQIhTic3JgY="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging.Abstractions",
+    "version": "8.0.3",
+    "hash": "sha256-5MSY1aEwUbRXehSPHYw0cBZyFcUH4jkgabddxhMiu3Q="
+  },
+  {
+    "pname": "Microsoft.IdentityModel.Abstractions",
+    "version": "8.19.2",
+    "hash": "sha256-vNGK6u6V+S0MIaYTg+sSkRF4XUjM1K+cKuR1a9aRCLs="
+  },
+  {
+    "pname": "Microsoft.IdentityModel.JsonWebTokens",
+    "version": "8.19.2",
+    "hash": "sha256-j9ai0NrgytDsfQiIijp1Ib4jRGX9lgREQBoE6XW9SOc="
+  },
+  {
+    "pname": "Microsoft.IdentityModel.Logging",
+    "version": "8.19.2",
+    "hash": "sha256-ja8PAYUNwlfIrkL6EOuZ7SgZfRJwIORGG/ETDD1BtRE="
+  },
+  {
+    "pname": "Microsoft.IdentityModel.Tokens",
+    "version": "8.19.2",
+    "hash": "sha256-POi3SzcK3+iB3104wXYh3ooVD1GbltwTUf+KMj//UYU="
+  },
+  {
+    "pname": "Microsoft.NET.StringTools",
+    "version": "17.6.3",
+    "hash": "sha256-H2Qw8x47WyFOd/VmgRmGMc+uXySgUv68UISgK8Frsjw="
+  },
+  {
+    "pname": "Microsoft.NET.StringTools",
+    "version": "18.4.0",
+    "hash": "sha256-uyHzUxlqdLe1QnDp4LNeANJcrSm/9zuxQyVcjUZNyAM="
+  },
+  {
+    "pname": "Microsoft.VisualStudio.Threading.Only",
+    "version": "17.13.61",
+    "hash": "sha256-OhXEAuF9PZAkZuHqHwdVODLjA/rIMqmD7nXJfVAQWA8="
+  },
+  {
+    "pname": "Microsoft.VisualStudio.Threading.Only",
+    "version": "17.14.15",
+    "hash": "sha256-o15PJKoIqyfgP2jqybgkydc8bKVZUpCCcrPR05rO7k4="
+  },
+  {
+    "pname": "Microsoft.VisualStudio.Validation",
+    "version": "17.13.22",
+    "hash": "sha256-ArINoBy7Q8bTCVPM9/y8MH0pe8TkhaYrH9PjrZijnY0="
+  },
+  {
+    "pname": "Microsoft.VisualStudio.Validation",
+    "version": "17.8.8",
+    "hash": "sha256-sB8GLRiJHX3Py7qeBUnUANiDWhyPtISon6HQs+8wKms="
+  },
+  {
+    "pname": "Nerdbank.MessagePack",
+    "version": "1.2.4",
+    "hash": "sha256-6Cb01QAHuSTVstpcx6aVVpcJEn5kIUa3OgUZmAIh70Q="
+  },
+  {
+    "pname": "Nerdbank.Streams",
+    "version": "2.13.16",
+    "hash": "sha256-VdiB31IDleh/hDFtxAtL2N0WAHo8PgyyyX3Q6/un93A="
+  },
+  {
+    "pname": "Newtonsoft.Json",
+    "version": "13.0.3",
+    "hash": "sha256-hy/BieY4qxBWVVsDqqOPaLy1QobiIapkbrESm6v2PHc="
+  },
+  {
+    "pname": "NSec.Cryptography",
+    "version": "26.4.0",
+    "hash": "sha256-uALH4P3UZHlLZNTzhHPt3UgX8Ew1y5eMr7xmg3dHDuc="
+  },
+  {
+    "pname": "PDFsharp",
+    "version": "6.2.4",
+    "hash": "sha256-VkeIIzmzJ8v22p6j+ILvszX41gLm/UUyOt+eeNpTz2c="
+  },
+  {
+    "pname": "PolyType",
+    "version": "1.3.1",
+    "hash": "sha256-J/7MGrY/O0MW429HtRFHPbOD21XLa0c1XSg+wJFky4w="
+  },
+  {
+    "pname": "SkiaSharp",
+    "version": "4.154.0",
+    "hash": "sha256-Wld8lL7KdxdcR5UDr+e8jYtLnngUdot9cz7mqMaWqzo="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.Linux",
+    "version": "4.154.0",
+    "hash": "sha256-W3t117+pC3DbTuhDAwhPnGgVYebXDERljcwb4muQ+Ig="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.macOS",
+    "version": "4.154.0",
+    "hash": "sha256-3GSWrYQ6H7wZxfHdocQRTXLHFL6tvYwHY8+efqw+FgA="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.Win32",
+    "version": "4.154.0",
+    "hash": "sha256-7HFSLXY3E/k/f+fbqQE3wuQz+K9xZQvPJluTvAp+Hpc="
+  },
+  {
+    "pname": "SQLitePCLRaw.bundle_e_sqlite3",
+    "version": "2.1.13",
+    "hash": "sha256-iaIW+AWdCcq8tFq3WsLxgLczMjwn1Bz5qYHcX1tcbA8="
+  },
+  {
+    "pname": "SQLitePCLRaw.core",
+    "version": "2.1.13",
+    "hash": "sha256-2T1ferP4ZMR3IqLZAEjDGhqsdD4VPYe59KB1ie4vna8="
+  },
+  {
+    "pname": "SQLitePCLRaw.lib.e_sqlite3",
+    "version": "2.1.13",
+    "hash": "sha256-0H0TtHeRI8+lazNItQTVeiq2/BDHZPtuLJ14eYfjkgE="
+  },
+  {
+    "pname": "SQLitePCLRaw.provider.e_sqlite3",
+    "version": "2.1.13",
+    "hash": "sha256-UT7yul0BwU0egDLZ0sosiYXffsfTUfDkCRdHYRSsH5w="
+  },
+  {
+    "pname": "StreamJsonRpc",
+    "version": "2.25.29",
+    "hash": "sha256-0Pe+axtiPfY4o1Nx6yl6oPffGP9QVV/JRIVz56XBERs="
+  },
+  {
+    "pname": "System.Security.Cryptography.Pkcs",
+    "version": "10.0.14",
+    "hash": "sha256-k1RCkYhTIV19QLXvWUCnZKQ4f0+YVK4nAJLjSSxQ2aI="
+  },
+  {
+    "pname": "System.Security.Cryptography.Pkcs",
+    "version": "8.0.1",
+    "hash": "sha256-KMNIkJ3yQ/5O6WIhPjyAIarsvIMhkp26A6aby5KkneU="
+  },
+  {
+    "pname": "YamlDotNet",
+    "version": "17.1.0",
+    "hash": "sha256-Zdlw62rVud2U94BQKqrp5OFQiDcQ9rRrKeaVnNxREjY="
+  }
+]
diff --git a/pkgs/by-name/no/novalist/package.nix b/pkgs/by-name/no/novalist/package.nix
new file mode 100644
index 000000000000..b4760693b787
--- /dev/null
+++ b/pkgs/by-name/no/novalist/package.nix
@@ -0,0 +1,159 @@
+{
+  lib,
+  buildNpmPackage,
+  buildDotnetModule,
+  buildFHSEnv,
+  copyDesktopItems,
+  dotnetCorePackages,
+  electron_44,
+  fetchFromGitHub,
+  makeDesktopItem,
+  makeWrapper,
+  nodejs_24,
+}:
+
+let
+  electron = electron_44;
+in
+buildNpmPackage (finalAttrs: {
+  pname = "novalist";
+  version = "3.7.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Drommedhar";
+    repo = "novalist-official";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kJgV+/LZYzsdV0KuZXnNUYIw/kVho2opASTZrnNDja8=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/app";
+
+  nodejs = nodejs_24;
+  npmDepsHash = "sha256-Pl1RI3sKWnx4vsu/93Rhf+SP/D/oZNfYxAjWrHBJ5OU=";
+  npmFlags = [ "--ignore-scripts" ];
+  makeCacheWritable = true;
+
+  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    makeWrapper
+  ];
+
+  preBuild = ''
+    # Upstream only records the released version after tagging
+    npm pkg set version=${finalAttrs.version}
+  '';
+
+  # `npm run build` also copies DOMPurify into the editor frames
+  npmBuildScript = "build";
+
+  installPhase = ''
+    runHook preInstall
+
+    # electron-vite bundles every runtime dependency into out/
+    mkdir -p $out/share/novalist
+    cp -r out package.json resources $out/share/novalist/
+
+    makeWrapper ${lib.getExe electron} $out/bin/novalist \
+      --add-flags $out/share/novalist \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+      --set NOVALIST_BACKEND_PATH ${lib.getExe finalAttrs.passthru.backendFhs} \
+      --set NOVALIST_DISABLE_SELF_UPDATE 1 \
+      --inherit-argv0
+
+    install -Dm644 build/icon.png $out/share/icons/hicolor/512x512/apps/novalist.png
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "novalist";
+      exec = "novalist %U";
+      icon = "novalist";
+      desktopName = "Novalist";
+      genericName = "Novel Writing";
+      comment = finalAttrs.meta.description;
+      categories = [
+        "Office"
+        "WordProcessor"
+      ];
+      startupWMClass = "Novalist";
+    })
+  ];
+
+  passthru.backend = buildDotnetModule {
+    pname = "${finalAttrs.pname}-backend";
+    inherit (finalAttrs) version src;
+
+    __structuredAttrs = true;
+
+    projectFile = "Novalist.Backend/Novalist.Backend.csproj";
+    nugetDeps = ./deps.json;
+
+    # Only development tools (Avalonia devtools, API compat checker)
+    postPatch = ''
+      rm dotnet-tools.json
+    '';
+
+    dotnet-sdk = dotnetCorePackages.sdk_10_0;
+    dotnet-runtime = dotnetCorePackages.aspnetcore_10_0;
+
+    dotnetFlags = [
+      "-p:VersionPrefix=${finalAttrs.version}"
+      "-p:ContinuousIntegrationBuild=true"
+      "-p:BuildAppleDesktopSpeech=false"
+    ];
+
+    executables = [ "Novalist.Backend" ];
+
+    meta = finalAttrs.meta // {
+      description = "Backend process of Novalist";
+      mainProgram = "Novalist.Backend";
+    };
+  };
+
+  # The AI Assistant and Speech extensions run inside the backend and download
+  # uv, a managed Python and manylinux wheels, which need a standard Linux layout.
+  passthru.backendFhs = buildFHSEnv {
+    name = "novalist-backend";
+    targetPkgs =
+      pkgs:
+      [
+        pkgs.numactl
+        pkgs.stdenv.cc.cc.lib
+        pkgs.zlib
+      ]
+      # AMD's ROCm torch wheels expect these on the system instead of bundling them.
+      ++ (with pkgs.rocmPackages; [
+        clr
+        hipblas
+        hipblaslt
+        hipfft
+        hiprand
+        hipsolver
+        hipsparse
+        hipsparselt
+        miopen
+        rccl
+        rocblas
+        rocsolver
+        roctracer
+      ]);
+    runScript = lib.getExe finalAttrs.passthru.backend;
+    meta.mainProgram = "novalist-backend";
+  };
+
+  meta = {
+    description = "Offline-first desktop application for writing novels";
+    homepage = "https://github.com/Drommedhar/novalist-official";
+    changelog = "https://github.com/Drommedhar/novalist-official/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ qf0xb ];
+    mainProgram = "novalist";
+    platforms = lib.platforms.linux;
+  };
+})
