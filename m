From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluxengine: init at unstable-2025-04-14
Date: Mon, 14 Jul 2025 18:29:59 +0000
Message-ID: <425174.patch.c3cf66ac6325@nixpkgs.nixlore.dev>
In-Reply-To: <425174@nixpkgs.nixlore.dev>
References: <425174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425174/commits/c3cf66ac632595de38adc7f88d3ff87f8e3230db
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluxengine/package.nix | 54 ++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/fl/fluxengine/package.nix

diff --git a/pkgs/by-name/fl/fluxengine/package.nix b/pkgs/by-name/fl/fluxengine/package.nix
new file mode 100644
index 000000000000..99a145ff0fa7
--- /dev/null
+++ b/pkgs/by-name/fl/fluxengine/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  python3,
+  protobuf_29,
+  zlib,
+  sqlite,
+  udev,
+  fmt,
+  wxGTK32,
+  wrapGAppsHook3,
+}:
+
+stdenv.mkDerivation {
+  pname = "fluxengine";
+  version = "unstable-2025-04-14";
+
+  src = fetchFromGitHub {
+    owner = "davidgiven";
+    repo = "fluxengine";
+    rev = "5293e1c18bd5c36f197ba496435388d8019fd5a3";
+    hash = "sha256-oi7/VHT1OA9rt1W6lW3ei+PRYB2qOUQ2U49Uo/kk2ps=";
+  };
+
+  buildInputs = [
+    protobuf_29
+    zlib
+    sqlite
+    udev
+    fmt
+  ];
+  nativeBuildInputs = [
+    pkg-config
+    python3
+    wxGTK32
+    wrapGAppsHook3
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    install -Dm555 {brother120tool,brother240tool,fluxengine,fluxengine-gui,upgrade-flux-file} $out/bin
+  '';
+
+  meta = {
+    description = "PSOC5 floppy disk imaging interface";
+    homepage = "https://github.com/davidgiven/fluxengine";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ matthewcroughan ];
+    mainProgram = "fluxengine";
+    platforms = lib.platforms.all;
+  };
+}
