From: "kilisei" <git@kilisei.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guac: init at 0.0.2
Date: Sat, 25 Apr 2026 20:34:48 +0000
Message-ID: <513459.patch.3f6f667b378d@nixpkgs.nixlore.dev>
In-Reply-To: <513459@nixpkgs.nixlore.dev>
References: <513459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513459/commits/3f6f667b378d6d3b431c5d9a00c24ce15d9ffa70
X-GitHub-Login: kilisei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guac/package.nix | 71 ++++++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/gu/guac/package.nix

diff --git a/pkgs/by-name/gu/guac/package.nix b/pkgs/by-name/gu/guac/package.nix
new file mode 100644
index 000000000000..2c0cd94335d9
--- /dev/null
+++ b/pkgs/by-name/gu/guac/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  buildGo126Module,
+  fetchFromGitHub,
+  pkg-config,
+  alsa-lib,
+  libx11,
+  libxrandr,
+  libxi,
+  libxcursor,
+  libxinerama,
+  libGL,
+  mesa,
+  libxxf86vm,
+  libglvnd,
+  makeWrapper,
+}:
+
+buildGo126Module rec {
+  pname = "guac";
+  version = "0.0.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "aabalke";
+    repo = "guac";
+    rev = "v${version}";
+    hash = "sha256-iHqeeo4MXYDjtJQ667gOYTZX8RbZ4HZspNt4so0ps8c=";
+  };
+
+  vendorHash = "sha256-tJYuEzk0yyEycFOneig9E3HI7xBT2EVy97itssSx5Lk=";
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = [
+    alsa-lib
+    libGL
+    libx11
+    libxrandr
+    libxi
+    libxcursor
+    libxinerama
+    mesa
+    libxxf86vm
+    libglvnd
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    go build -o guac .
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mv guac $out/bin/guac
+    wrapProgram $out/bin/guac --set LD_LIBRARY_PATH "${mesa}/lib:${libglvnd}/lib:${libGL}/lib"
+  '';
+
+  meta = {
+    description = "NDS, GBA, GBC, DMG Emulator written in golang";
+    homepage = "https://github.com/aabalke/guac";
+    license = lib.licenses.bsd3;
+    maintainers = [ ];
+    mainProgram = "guac";
+  };
+}
