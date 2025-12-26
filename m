From: "CMCDragonkai" <roger.qiu@polyhack.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] manager-io-server: init at 25.12.21.3153
Date: Fri, 26 Dec 2025 04:06:00 +0000
Message-ID: <474240.patch.2b96639da925@nixpkgs.nixlore.dev>
In-Reply-To: <474240@nixpkgs.nixlore.dev>
References: <474240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474240/commits/2b96639da9258eec8dd7e03cbd6e1df80603f5a6
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/manager-io-server/package.nix | 83 +++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/ma/manager-io-server/package.nix

diff --git a/pkgs/by-name/ma/manager-io-server/package.nix b/pkgs/by-name/ma/manager-io-server/package.nix
new file mode 100644
index 000000000000..a174f0da2d46
--- /dev/null
+++ b/pkgs/by-name/ma/manager-io-server/package.nix
@@ -0,0 +1,83 @@
+{ lib
+, stdenvNoCC
+, stdenv
+, fetchurl
+, patchelf
+, makeWrapper
+, icu
+, openssl
+, zlib
+}:
+
+let
+  pname = "manager-io-server";
+  version = "25.12.21.3153";
+
+  arch =
+    if stdenvNoCC.hostPlatform.isAarch64 then "arm64"
+    else if stdenvNoCC.hostPlatform.isx86_64 then "x64"
+    else throw "Unsupported platform: ${stdenvNoCC.hostPlatform.system}";
+
+  hashes = {
+    x64   = "sha256-JbdFJzFOdik2bfp6xNIOPi50Vru8YAqskSqX+a2fJ/4=";
+    arm64 = "sha256-VrWTshqFe0cygkcyA6ijEBzjwocMRdaWeiknkHCWk5k=";
+  };
+
+  src = fetchurl {
+    url = "https://github.com/Manager-io/Manager/releases/download/${version}/ManagerServer-linux-${arch}.tar.gz";
+    hash = hashes.${arch} or (throw "Missing hash for arch=${arch}");
+  };
+
+  rpath = lib.makeLibraryPath [
+    stdenv.cc.cc
+    icu
+    openssl
+    zlib
+  ];
+in
+stdenvNoCC.mkDerivation {
+  inherit pname version src;
+
+  nativeBuildInputs = [ patchelf makeWrapper ];
+
+  # Avoid unintended fixups; we only do the patchelf we explicitly want.
+  dontStrip = true;
+  dontPatchELF = true;
+
+  unpackPhase = "true";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/libexec/${pname}"
+    tar -xzf "$src" -C "$out/libexec/${pname}"
+    chmod +x "$out/libexec/${pname}/ManagerServer"
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    appDir="$out/libexec/${pname}"
+    bin="$appDir/ManagerServer"
+
+    patchelf --set-interpreter "$(cat ${stdenv.cc}/nix-support/dynamic-linker)" "$bin"
+    patchelf --set-rpath "${rpath}" "$bin"
+
+    mkdir -p "$out/bin"
+
+    # Keep upstream executable name (ManagerServer) and preserve caller PWD
+    makeWrapper "$bin" "$out/bin/ManagerServer" \
+      --set ASPNETCORE_ENVIRONMENT Production \
+      --set DOTNET_SYSTEM_GLOBALIZATION_INVARIANT 0 \
+      --prefix LD_LIBRARY_PATH : "$appDir:${rpath}"
+  '';
+
+  meta = with lib; {
+    description = "Manager.io Server Edition (ManagerServer)";
+    homepage = "https://www.manager.io/server-edition";
+    license = licenses.unfree;
+    platforms = [ "x86_64-linux" "aarch64-linux" ];
+    mainProgram = "ManagerServer";
+    sourceProvenance = [ sourceTypes.binaryNativeCode ];
+  };
+}
