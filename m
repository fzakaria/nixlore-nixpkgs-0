From: "chordtoll" <git@chordtoll.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] frodo4: init at 4.5
Date: Sun, 01 Feb 2026 07:40:55 +0000
Message-ID: <485860.patch.42e2dc8b17f6@nixpkgs.nixlore.dev>
In-Reply-To: <485860@nixpkgs.nixlore.dev>
References: <485860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485860/commits/42e2dc8b17f6c879762f352afd2d8daa0f1cf54c
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frodo4/package.nix | 44 ++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/fr/frodo4/package.nix

diff --git a/pkgs/by-name/fr/frodo4/package.nix b/pkgs/by-name/fr/frodo4/package.nix
new file mode 100644
index 000000000000..a4d37b3a3e3d
--- /dev/null
+++ b/pkgs/by-name/fr/frodo4/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoconf,
+  automake,
+  pkg-config,
+  SDL2,
+  wrapGAppsHook3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "frodo4";
+  version = "4.5";
+
+  src = fetchFromGitHub {
+    owner = "cebix";
+    repo = "frodo4";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-C9WniyzSGpfs5fZOqqDlFz0je0K5VEpcND5QCaXm9K0=";
+  };
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    SDL2
+  ];
+
+  configureScript = "./autogen.sh";
+
+  meta = {
+    homepage = "https://github.com/cebix/frodo4";
+    description = "C64 emulator with emphasis on graphical accuracy";
+    mainProgram = "Frodo";
+    license = with lib.licenses; [ gpl2Only ];
+    maintainers = with lib.maintainers; [ chordtoll ];
+    platforms = lib.platforms.all;
+  };
+})
