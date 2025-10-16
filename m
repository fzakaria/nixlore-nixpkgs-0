From: "Connor" <cspear1994@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] Remove vintagestory-server.nix
Date: Thu, 16 Oct 2025 01:24:49 +0000
Message-ID: <452440.patch.cb6b2cba026a@nixpkgs.nixlore.dev>
In-Reply-To: <452440@nixpkgs.nixlore.dev>
References: <452440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452440/commits/cb6b2cba026a7dcc877045106cb59d4312caf954
X-GitHub-Login: cspeardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vintagestory-server.nix                   | 55 -------------------
 1 file changed, 55 deletions(-)
 delete mode 100644 pkgs/by-name/vi/vintagestory-server/vintagestory-server.nix

diff --git a/pkgs/by-name/vi/vintagestory-server/vintagestory-server.nix b/pkgs/by-name/vi/vintagestory-server/vintagestory-server.nix
deleted file mode 100644
index ed6d119d5791..000000000000
--- a/pkgs/by-name/vi/vintagestory-server/vintagestory-server.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  autoPatchelfHook,
-  dotnet-runtime_8,
-  makeWrapper,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "vintagestory-server";
-  version = "1.21.5";
-
-  src = fetchurl {
-    url = "https://cdn.vintagestory.at/gamefiles/stable/vs_server_linux-x64_${version}.tar.gz";
-    hash = "sha256-Js9l53S2156whJlV/D3m0id+lDerEfsQaMotWJ0sygM=";
-  };
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    makeWrapper
-  ];
-  buildInputs = [
-    stdenv.cc.cc.lib
-    dotnet-runtime_8
-  ];
-
-  sourceRoot = ".";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    cp -r * $out/
-
-    makeWrapper '${lib.getExe dotnet-runtime_8}' "$out/bin/vintagestory-server" --append-flags "$out/VintagestoryServer.dll"
-
-    chmod +x $out/bin/vintagestory-server
-
-    wrapProgram $out/bin/vintagestory-server \
-      --prefix PATH : ${lib.makeBinPath [ dotnet-runtime_8 ]}
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    homepage = "https://vintagestory.at/";
-    description = "Dedicated server for Vintage Story, an in-development indie sandbox game about innovation and exploration";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    platforms = [ "x86_64-linux" ];
-    license = licenses.unfree;
-    mainProgram = "VintageStoryServer";
-    maintainers = with maintainers; [ cspeardev ];
-  };
-}
