From: "eon5942" <eon5942@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] timer-cli: init at 0-unstable-2026-11-13
Date: Fri, 13 Nov 2026 01:57:00 +0000
Message-ID: <587467.patch.eb4d95be01c3@nixpkgs.nixlore.dev>
In-Reply-To: <587467@nixpkgs.nixlore.dev>
References: <587467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587467/commits/eb4d95be01c34de6a67ff65afa144e8daf5aa770
X-GitHub-Login: eon5942
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/timer-cli/package.nix | 34 +++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ti/timer-cli/package.nix

diff --git a/pkgs/by-name/ti/timer-cli/package.nix b/pkgs/by-name/ti/timer-cli/package.nix
new file mode 100644
index 000000000000..2cc41efca4e4
--- /dev/null
+++ b/pkgs/by-name/ti/timer-cli/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "timer-cli";
+  version = "0-unstable-2026-11-13";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "eon5942";
+    repo = "timer";
+    rev = "3cf58f343e008edbc4f48c11ae59d601850394e0";
+    hash = "sha256-sV6faACVC4ULYhhxeTww9bo2fdMF9fZXXc8GP4YEeM0=";
+  };
+
+  buildPhase = "${stdenv.cc.targetPrefix}c++ -O2 -o timer timer.cpp";
+  installPhase = "install -Dm755 timer $out/bin/timer";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A Linux CLI timer made in C++";
+    homepage = "https://github.com/eon5942/timer";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ eon5942 ];
+    mainProgram = "timer";
+    platforms = lib.platforms.linux;
+  };
+})
