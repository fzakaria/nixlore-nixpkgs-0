From: "Krit Dass" <dasskrit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cosmic-ext-applet-clipboard-manager: init at 0-unstable-2026-03-04
Date: Wed, 04 Mar 2026 21:33:32 +0000
Message-ID: <496706.patch.71f8f21a5019@nixpkgs.nixlore.dev>
In-Reply-To: <496706@nixpkgs.nixlore.dev>
References: <496706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496706/commits/71f8f21a50192425577f92f97eb5212a85dd0588
X-GitHub-Login: kritdass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 70 +++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/co/cosmic-ext-applet-clipboard-manager/package.nix

diff --git a/pkgs/by-name/co/cosmic-ext-applet-clipboard-manager/package.nix b/pkgs/by-name/co/cosmic-ext-applet-clipboard-manager/package.nix
new file mode 100644
index 000000000000..7884120c66ef
--- /dev/null
+++ b/pkgs/by-name/co/cosmic-ext-applet-clipboard-manager/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  libcosmicAppHook,
+  pkg-config,
+  just,
+  libxkbcommon,
+  wayland,
+  stdenv,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cosmic-ext-applet-clipboard-manager";
+  version = "0-unstable-2026-03-04";
+
+  src = fetchFromGitHub {
+    owner = "cosmic-utils";
+    repo = "clipboard-manager";
+    rev = "d8840236acbaf3679acd7c4b10102b86e7da27f6";
+    hash = "sha256-GTSz0NRRImdweLx0PdgrwJ/iL5ujeyysbxAuHlX5AUQ=";
+  };
+
+  cargoHash = "sha256-0CziruLYJrku1FO7tBSJRNtS5JyhjDWxTEcOwUVYmSk=";
+
+  nativeBuildInputs = [
+    libcosmicAppHook
+    pkg-config
+    just
+  ];
+
+  buildInputs = [
+    libxkbcommon
+    wayland
+  ];
+
+  postPatch = ''
+    substituteInPlace justfile \
+      --replace-warn '`git rev-parse --short HEAD`' '"${version}"'
+  '';
+
+  dontUseJustBuild = true;
+  dontUseJustCheck = true;
+
+  justFlags = [
+    "--set"
+    "prefix"
+    (placeholder "out")
+    "--set"
+    "cargo-target-dir"
+    "target/${stdenv.hostPlatform.rust.cargoShortTarget}"
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version"
+      "branch=HEAD"
+    ];
+  };
+
+  meta = with lib; {
+    description = "Clipboard manager applet for COSMIC";
+    homepage = "https://github.com/cosmic-utils/clipboard-manager";
+    license = licenses.gpl3Only;
+    mainProgram = "cosmic-ext-applet-clipboard-manager";
+    maintainers = with maintainers; [ krit ];
+    platforms = platforms.linux;
+  };
+}
