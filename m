From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansiweather: init at 1.19.0-unstable-2025-12-29
Date: Thu, 04 Jun 2026 17:11:05 +0000
Message-ID: <528037.patch.0ac46bb78a2b@nixpkgs.nixlore.dev>
In-Reply-To: <528037@nixpkgs.nixlore.dev>
References: <528037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528037/commits/0ac46bb78a2b085c4806ded8b25e332fa0fe18dc
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansiweather/package.nix | 68 +++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/an/ansiweather/package.nix

diff --git a/pkgs/by-name/an/ansiweather/package.nix b/pkgs/by-name/an/ansiweather/package.nix
new file mode 100644
index 000000000000..134e523c229c
--- /dev/null
+++ b/pkgs/by-name/an/ansiweather/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  curl,
+  jq,
+  bc,
+  coreutils,
+  findutils,
+  gnugrep,
+  gnused,
+  makeWrapper,
+  installShellFiles,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "ansiweather";
+  version = "1.19.0-unstable-2025-12-29";
+
+  src = fetchFromGitHub {
+    owner = "fcambus";
+    repo = "ansiweather";
+    rev = "39f43f31659972415be2d19889f0f9540db752d7";
+    hash = "sha256-buKfpzD4o+iQjX2djF3qF9HMb9qyU9OU5p8VnFxMv8s=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    installShellFiles
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 ansiweather $out/bin/ansiweather
+
+    installManPage ansiweather.1
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/ansiweather \
+      --set PATH ${
+        lib.makeBinPath [
+          coreutils
+          findutils
+          gnugrep
+          gnused
+          jq
+          bc
+          curl
+        ]
+      }
+  '';
+
+  meta = {
+    description = "Display weather in terminal with ANSI colors and Unicode symbols";
+    homepage = "https://github.com/fcambus/ansiweather";
+    mainProgram = "ansiweather";
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
