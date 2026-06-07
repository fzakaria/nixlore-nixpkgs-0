From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wordwarvi: init at 1.0.4-unstable-2025-09-25
Date: Sun, 07 Jun 2026 09:05:00 +0000
Message-ID: <529073.patch.16eae1dac1cf@nixpkgs.nixlore.dev>
In-Reply-To: <529073@nixpkgs.nixlore.dev>
References: <529073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529073/commits/16eae1dac1cf92bbcb30af335af11b8fb2d95b74
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/wo/wordwarvi/package.nix | 75 +++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/wo/wordwarvi/package.nix

diff --git a/pkgs/by-name/wo/wordwarvi/package.nix b/pkgs/by-name/wo/wordwarvi/package.nix
new file mode 100644
index 000000000000..812c51ab6f20
--- /dev/null
+++ b/pkgs/by-name/wo/wordwarvi/package.nix
@@ -0,0 +1,75 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  fetchDebianPatch,
+  pkg-config,
+  portaudio,
+  libvorbis,
+  gtk3,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wordwarvi";
+  version = "1.0.4-unstable-2025-09-25";
+
+  src = fetchFromGitHub {
+    owner = "smcameron";
+    repo = "wordwarvi";
+    rev = "3611fca0158b20610daa0e5ce9ed86e197660c37";
+    hash = "sha256-6mwB54FHcneCf9CmwRMRrORwhhCrkxZTfQ97/c49uMo=";
+  };
+
+  patches = [
+    (fetchDebianPatch {
+      inherit (finalAttrs) pname;
+      version = "1.0.4";
+      debianRevision = "3";
+      patch = "Port-to-GTK-3.patch";
+      hash = "sha256-x68mXETSklcwCi/3IaQTXNWW1q/RYeAwcxQ7U9oFaLw=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace Makefile --replace-fail '/bin/rm' 'rm'
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    portaudio
+    libvorbis
+    gtk3
+  ];
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+    "BINDIR=$(PREFIX)/bin"
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Retro-styled side scrolling shoot'em up arcade game";
+    homepage = "https://smcameron.github.io/wordwarvi/";
+    maintainers = with lib.maintainers; [ marcin-serwin ];
+    license =
+      with lib.licenses;
+      AND [
+        gpl2Plus
+
+        # Sounds
+        cc-by-30
+        cc-by-sa-30
+      ];
+  };
+  platforms = lib.platforms.linux;
+  mainProgram = "wordwarvi";
+})
