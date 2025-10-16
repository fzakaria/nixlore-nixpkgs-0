From: "Connor" <cspear1994@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] vintagestory-server: init at 1.21.5
Date: Thu, 16 Oct 2025 01:24:43 +0000
Message-ID: <452440.patch.8181b96631c3@nixpkgs.nixlore.dev>
In-Reply-To: <452440@nixpkgs.nixlore.dev>
References: <452440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452440/commits/8181b96631c304f262da6bb0c691257d0ab01f43
X-GitHub-Login: cspeardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vintagestory-server.nix                   | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/vi/vintagestory-server/vintagestory-server.nix

diff --git a/pkgs/by-name/vi/vintagestory-server/vintagestory-server.nix b/pkgs/by-name/vi/vintagestory-server/vintagestory-server.nix
new file mode 100644
index 000000000000..9fc16d96e3da
--- /dev/null
+++ b/pkgs/by-name/vi/vintagestory-server/vintagestory-server.nix
@@ -0,0 +1,47 @@
+{ lib, stdenv, fetchurl, autoPatchelfHook, dotnet-runtime_8, makeWrapper }:
+
+stdenv.mkDerivation rec {
+  pname = "vintagestory-server";
+  version = "1.21.5";
+
+  src = fetchurl {
+    url =
+      "https://cdn.vintagestory.at/gamefiles/stable/vs_server_linux-x64_${version}.tar.gz";
+    sha256 = "sha256-Js9l53S2156whJlV/D3m0id+lDerEfsQaMotWJ0sygM=";
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook makeWrapper ];
+  buildInputs = [ stdenv.cc.cc.lib dotnet-runtime_8 ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp -r * $out/
+
+    cat <<EOF > $out/bin/vintagestory-server
+    #!/usr/bin/env bash
+    cd "$out"
+    exec dotnet VintagestoryServer.dll "\$@"
+    EOF
+
+    chmod +x $out/bin/vintagestory-server
+
+    wrapProgram $out/bin/vintagestory-server \
+      --prefix PATH : ${lib.makeBinPath [ dotnet-runtime_8 ]}
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://vintagestory.at/";
+    description =
+      "Dedicated server for Vintage Story, an in-development indie sandbox game about innovation and exploration";
+    platforms = [ "x86_64-linux" ];
+    license = licenses.unfree;
+    mainProgram = "VintageStoryServer";
+    maintainers = with maintainers; [ cspeardev ];
+  };
+}
