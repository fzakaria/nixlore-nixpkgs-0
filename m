From: "AhmedAmrNabil" <ahmedamr24680@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] claude-desktop: init at 1.17377.0
Date: Wed, 01 Jul 2026 00:20:04 +0000
Message-ID: <537238.patch.3730184d837f@nixpkgs.nixlore.dev>
In-Reply-To: <537238@nixpkgs.nixlore.dev>
References: <537238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537238/commits/3730184d837ff6cbb2aa8a8b805da751f2e2d3ca
X-GitHub-Login: AhmedAmrNabil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claude-desktop/package.nix | 82 ++++++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/cl/claude-desktop/package.nix

diff --git a/pkgs/by-name/cl/claude-desktop/package.nix b/pkgs/by-name/cl/claude-desktop/package.nix
new file mode 100644
index 000000000000..3c88091e9d2d
--- /dev/null
+++ b/pkgs/by-name/cl/claude-desktop/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenv,
+  dpkg,
+  autoPatchelfHook,
+  wrapGAppsHook3,
+  nspr,
+  nss,
+  libgbm,
+  alsa-lib,
+  libseccomp,
+  libcap_ng,
+  libglvnd,
+  fetchurl,
+}:
+let
+  platforms = {
+    "x86_64-linux" = {
+      platform = "amd64";
+      hash = "sha256-VjyN+O47lXyiNBFZgDhulgAH7Yz8jMBMd9WKjUP2wBg=";
+    };
+    "aarch64-linux" = {
+      platform = "arm64";
+      hash = "sha256-R1ms8ZtqyYH7rlzRwlqCjunG6Vz6nqTLjJzNfC/FOHE=";
+    };
+  };
+  source = builtins.getAttr stdenv.hostPlatform.system platforms;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "claude-desktop";
+  version = "1.17377.0";
+
+  src = fetchurl {
+    url = "https://downloads.claude.ai/claude-desktop/apt/stable/pool/main/c/claude-desktop/claude-desktop_${finalAttrs.version}_${source.platform}.deb";
+    hash = source.hash;
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    nspr
+    nss
+    libgbm
+    alsa-lib
+    libseccomp.lib
+    libcap_ng
+  ];
+
+  unpackPhase = ''
+    ar x $src
+    tar --no-same-permissions --no-same-owner -xf data.tar.xz
+  '';
+
+  installPhase = ''
+    mkdir -p $out
+    cp -r usr/* $out/
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/claude-desktop \
+        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libglvnd ]}
+  '';
+
+  dontConfigure = true;
+  dontBuild = true;
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  meta = {
+    description = "Desktop application for Claude.ai";
+    homepage = "https://claude.ai";
+    license = lib.licenses.unfree;
+    mainProgram = "claude-desktop";
+    maintainers = with lib.maintainers; [ AhmedAmr ];
+    platforms = lib.platforms.linux;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
