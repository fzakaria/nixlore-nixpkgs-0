From: "Nguyen Hong Hiep" <syaorancode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayshadow: init at 1.0.0
Date: Tue, 01 Sep 2026 03:52:00 +0000
Message-ID: <558657.patch.0b28eca9d54a@nixpkgs.nixlore.dev>
In-Reply-To: <558657@nixpkgs.nixlore.dev>
References: <558657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558657/commits/0b28eca9d54ae79a320d8e15522c5847223718a3
X-GitHub-Login: justanoobcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayshadow/package.nix | 86 +++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/wa/wayshadow/package.nix

diff --git a/pkgs/by-name/wa/wayshadow/package.nix b/pkgs/by-name/wa/wayshadow/package.nix
new file mode 100644
index 000000000000..5589dafbb013
--- /dev/null
+++ b/pkgs/by-name/wa/wayshadow/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenv,
+  cairo,
+  fetchFromGitHub,
+  glib,
+  gtk3,
+  libappindicator,
+  libinput,
+  libxkbcommon,
+  nix-update-script,
+  pango,
+  pkg-config,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wayshadow";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "justanoobcoder";
+    repo = "wayshadow";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YNJWirakjJnqp119NQunRuXeQd7JYDghyi8NavtfQGI=";
+  };
+
+  strictDeps = true;
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    cairo
+    glib
+    gtk3
+    libappindicator
+    libinput
+    libxkbcommon
+    pango
+    wayland
+    wayland-protocols
+  ];
+
+  makeFlags = [
+    "WAYLAND_PROTOCOLS_DIR=${wayland-protocols}/share/wayland-protocols"
+    "GIT_COMMIT=nix-build"
+  ];
+
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+
+    make test
+
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D -m 755 wayshadow        $out/bin/wayshadow
+    install -D -m 644 man/wayshadow.1  $out/share/man/man1/wayshadow.1
+    install -D -m 644 man/wayshadow.conf.5 $out/share/man/man5/wayshadow.conf.5
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Keystroke visualizer for Wayland compositors";
+    homepage = "https://github.com/justanoobcoder/wayshadow";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ justanoobcoder ];
+    platforms = lib.platforms.linux;
+    mainProgram = "wayshadow";
+  };
+})
