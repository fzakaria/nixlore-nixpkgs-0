From: "rcx2135" <rcx2135@rcx2135.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] _9oclock: init at 0.1.2
Date: Mon, 07 Dec 2026 18:51:58 +0000
Message-ID: <598885.patch.de71c14bfb9f@nixpkgs.nixlore.dev>
In-Reply-To: <598885@nixpkgs.nixlore.dev>
References: <598885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598885/commits/de71c14bfb9f2eeb46f1e7a47643d2e6294c3686
X-GitHub-Login: rcx2135
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_9/_9oclock/package.nix | 55 ++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/_9/_9oclock/package.nix

diff --git a/pkgs/by-name/_9/_9oclock/package.nix b/pkgs/by-name/_9/_9oclock/package.nix
new file mode 100644
index 000000000000..c081eef37730
--- /dev/null
+++ b/pkgs/by-name/_9/_9oclock/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  wayland-scanner,
+  xxd,
+  wayland,
+  wayland-protocols,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "9oclock";
+  version = "0.1.2";
+
+  src = fetchFromGitHub {
+    owner = "rcx2135";
+    repo = "9oclock";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-w98JxQRshDAT4e/q1079BEk9YnZoS6T9uw7TrM4QoW8=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    wayland-scanner
+    xxd
+  ];
+
+  buildInputs = [
+    wayland
+    wayland-protocols
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 build/9oclock -t $out/bin
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Xeyes clone for Wayland using the side-eye emoji";
+    homepage = "https://github.com/rcx2135/9oclock";
+    changelog = "https://github.com/rcx2135/9oclock/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ rcx2135 ];
+    platforms = lib.platforms.linux;
+    mainProgram = "9oclock";
+  };
+})
