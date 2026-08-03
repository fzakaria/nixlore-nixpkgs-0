From: "Leandro Emmanuel Reina Kiperman" <leandro.reina@ororatech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] memgraph: init at 3.14.0
Date: Mon, 03 Aug 2026 11:15:24 +0000
Message-ID: <548777.patch.04ce0058563a@nixpkgs.nixlore.dev>
In-Reply-To: <548777@nixpkgs.nixlore.dev>
References: <548777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548777/commits/04ce0058563a80d97e173ca871d091f161d9ea11
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/memgraph/package.nix | 82 ++++++++++++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/me/memgraph/package.nix

diff --git a/pkgs/by-name/me/memgraph/package.nix b/pkgs/by-name/me/memgraph/package.nix
new file mode 100644
index 000000000000..1914d7843fcc
--- /dev/null
+++ b/pkgs/by-name/me/memgraph/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  dpkg,
+  libseccomp,
+  libz,
+  openssl,
+  python313,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "memgraph";
+  version = "3.14.0";
+  src = fetchurl {
+    url = "https://download.memgraph.com/memgraph/v${finalAttrs.version}/${
+      {
+        "x86_64-linux" = "x86_64";
+        "aarch64-linux" = "aarch64";
+      }
+      .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}")
+    }-deb/memgraph_${finalAttrs.version}-1_${
+      {
+        "x86_64-linux" = "amd64";
+        "aarch64-linux" = "arm64";
+      }
+      .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}")
+    }.deb";
+    hash =
+      {
+        "x86_64-linux" = "sha256-obzeY21pi0iQ5LMpbcSlljDqyyy2OYDgdU8EKM03/0c=";
+        "aarch64-linux" = "sha256-LxqpKq0Vd0nr505ShvLVV2mCfIQEPHx85CpazPPAR9c=";
+      }
+      .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+  ];
+  buildInputs = [
+    (lib.getLib stdenv.cc.cc)
+    libseccomp
+    libz
+    openssl
+    python313
+  ];
+
+  unpackPhase = ''
+    dpkg -X $src .
+  '';
+  dontConfigure = true;
+  dontBuild = true;
+  installPhase = ''
+    mkdir -p $out
+
+    mv ./etc $out/etc
+    mv ./usr/bin $out/bin
+    mv ./usr/include $out/include
+    mv ./usr/lib $out/lib
+    mv ./usr/share $out/share
+
+    ln -sf ../lib/memgraph/memgraph $out/bin
+  '';
+
+  meta = {
+    description = "High-performance open-source in-memory graph database";
+    homepage = "https://memgraph.com/";
+    changelog = "https://memgraph.com/docs/release-notes";
+    mainProgram = "memgraph";
+    license = lib.licenses.bsl11;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    maintainers = with lib.maintainers; [ kip93 ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
