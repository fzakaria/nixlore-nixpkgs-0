From: "Jacka" <111729221+Jacka10086@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wmediumd: init at unstable-2026-07-23
Date: Sun, 06 Sep 2026 03:12:30 +0000
Message-ID: <560400.patch.5ee945bfa045@nixpkgs.nixlore.dev>
In-Reply-To: <560400@nixpkgs.nixlore.dev>
References: <560400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560400/commits/5ee945bfa045699367e1aaf15d5b0546a8d4c6e1
X-GitHub-Login: Jacka10086
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wm/wmediumd/package.nix | 56 ++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/wm/wmediumd/package.nix

diff --git a/pkgs/by-name/wm/wmediumd/package.nix b/pkgs/by-name/wm/wmediumd/package.nix
new file mode 100644
index 000000000000..2d6a8afdb44c
--- /dev/null
+++ b/pkgs/by-name/wm/wmediumd/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  libconfig,
+  libevent,
+  libnl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wmediumd";
+  version = "unstable-2026-07-23";
+
+  src = fetchFromGitHub {
+    owner = "ramonfontes";
+    repo = "wmediumd";
+    rev = "ebfdc7c600c003885c0e5a5c7dfd2d0b2ae70229";
+    hash = "sha256-w8xA8/8RuXqE0gQdaWBqFCDbgeC/SBYfKjBqmASN8nU=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    libconfig
+    libevent
+    libnl
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Only build the wmediumd binary; the root Makefile would also build tests/.
+  buildPhase = ''
+    runHook preBuild
+    make -C wmediumd
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 wmediumd/wmediumd $out/bin/wmediumd
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Wireless medium simulator for the mac80211_hwsim kernel module (Mininet-WiFi fork)";
+    homepage = "https://github.com/ramonfontes/wmediumd";
+    # The repository has no LICENSE file; upstream source headers state
+    # "Copyright (c) 2011 cozybit Inc." and GPL-2.0-or-later.
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ jacka10086 ];
+    mainProgram = "wmediumd";
+    platforms = lib.platforms.linux;
+  };
+})
