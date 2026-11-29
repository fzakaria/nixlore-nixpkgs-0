From: "Linus Warnatz" <linus@libewa.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stellwerksim: init at 1.0.2
Date: Sun, 29 Nov 2026 20:47:10 +0000
Message-ID: <595215.patch.81a0f3d76d19@nixpkgs.nixlore.dev>
In-Reply-To: <595215@nixpkgs.nixlore.dev>
References: <595215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595215/commits/81a0f3d76d199fae26c9c12792af8481c8fe6acb
X-GitHub-Login: libewa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stellwerksim/package.nix | 63 ++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/st/stellwerksim/package.nix

diff --git a/pkgs/by-name/st/stellwerksim/package.nix b/pkgs/by-name/st/stellwerksim/package.nix
new file mode 100644
index 000000000000..1e05180572bd
--- /dev/null
+++ b/pkgs/by-name/st/stellwerksim/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  jdk25,
+  makeWrapper,
+
+  libbsd,
+  libmd,
+  libx11,
+  libxau,
+  libxcb,
+  libxdmcp,
+  libxext,
+  libxi,
+  libxrender,
+  libxtst,
+  wayland,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "stellwerksim";
+  version = "1.0.2";
+
+  src = fetchurl {
+    url = "https://www.stellwerksim.de/launcher/StellwerkSim-${finalAttrs.version}.jar";
+    hash = "sha256-frceBmAvC9iZSLP6dqNXZuTci/2JzJIpzfIWUbsl/CI=";
+  };
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [
+    libbsd
+    libmd
+    libx11
+    libxau
+    libxcb
+    libxdmcp
+    libxext
+    libxi
+    libxrender
+    libxtst
+    wayland
+  ];
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/share/stellwerksim"
+    install -m 644 $src -T "$out/share/stellwerksim/StellwerkSim-${finalAttrs.version}.jar"
+    makeWrapper ${lib.getExe jdk25} "$out/bin/StellwerkSim" \
+      --add-flags "-jar $out/share/stellwerksim/StellwerkSim-${finalAttrs.version}.jar"
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Simulation von Gleisbildstellwerken";
+    homepage = "https://www.stellwerksim.de/";
+    mainProgram = "StellwerkSim";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ libewa ];
+  };
+  strictDeps = true;
+  __structuredAttrs = true;
+})
