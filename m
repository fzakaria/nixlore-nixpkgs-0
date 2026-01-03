From: "mlyxshi" <mlyxdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snell: init at 5.0.1
Date: Sat, 03 Jan 2026 10:07:19 +0000
Message-ID: <476546.patch.c52c9e05baa7@nixpkgs.nixlore.dev>
In-Reply-To: <476546@nixpkgs.nixlore.dev>
References: <476546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476546/commits/c52c9e05baa7784108ad2354822d1872b977b282
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snell/package.nix | 54 +++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/sn/snell/package.nix

diff --git a/pkgs/by-name/sn/snell/package.nix b/pkgs/by-name/sn/snell/package.nix
new file mode 100644
index 000000000000..c55ab58baa1e
--- /dev/null
+++ b/pkgs/by-name/sn/snell/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  autoPatchelfHook,
+  upx,
+}:
+let
+  platformMap = {
+    "x86_64-linux" = "linux-amd64";
+    "aarch64-linux" = "linux-aarch64";
+  };
+  system = stdenv.hostPlatform.system;
+  platform = platformMap.${system} or (throw "Unsupported platform: ${system}");
+  hashs = {
+    "x86_64-linux" = "sha256-J2kRVJRC0GhxLMarg7Ucdk8uvzTsKbFHePEflPjwsHU=";
+    "aarch64-linux" = "sha256-UT+Rd6TEMYL/+xfqGxGN/tiSBvN8ntDrkCBj4PuMRwg=";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "snell-server";
+  version = "5.0.1";
+
+  src = fetchzip {
+    url = "https://dl.nssurge.com/snell/snell-server-v${finalAttrs.version}-${platform}.zip";
+    hash = hashs.${system};
+  };
+
+  nativeBuildInputs = [
+    upx
+    autoPatchelfHook
+  ];
+  buildInputs = [
+    (lib.getLib stdenv.cc.cc)
+  ];
+  installPhase = ''
+    runHook preInstall
+    upx -d snell-server
+    install -Dm755 snell-server $out/bin/snell-server
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Lean encrypted proxy protocol";
+    homepage = "https://kb.nssurge.com/surge-knowledge-base/release-notes/snell";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = lib.attrNames platformMap;
+    maintainers = with lib.maintainers; [
+      mlyxshi
+    ];
+    mainProgram = "snell-server";
+  };
+})
