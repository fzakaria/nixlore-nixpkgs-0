From: "Jinser Kafka" <aimer@purejs.icu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] isocline: init at 1.0.9
Date: Wed, 23 Jul 2025 20:55:14 +0000
Message-ID: <427863.patch.333ee82a8417@nixpkgs.nixlore.dev>
In-Reply-To: <427863@nixpkgs.nixlore.dev>
References: <427863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427863/commits/333ee82a8417337aa45f20577a66d6091e57ea27
X-GitHub-Login: jetjinser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sizhe Zhao <prc.zhao@outlook.com>
---
 pkgs/by-name/is/isocline/package.nix | 43 ++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/is/isocline/package.nix

diff --git a/pkgs/by-name/is/isocline/package.nix b/pkgs/by-name/is/isocline/package.nix
new file mode 100644
index 000000000000..90b62bdeef02
--- /dev/null
+++ b/pkgs/by-name/is/isocline/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+let
+  extension = lib.optionalString stdenv.hostPlatform.isMinGW ".exe";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "isocline";
+  version = "1.0.9";
+
+  src = fetchFromGitHub {
+    owner = "daanx";
+    repo = "isocline";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-9hMvXa9+7XtB2pMQ3mQYccdM0wyscUooMpBwDoh1DiA=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -d "$out/lib" "$out/bin" "$out/include"
+    install -Dm644 libisocline.a $out/lib
+    install -Dm644 $src/include/*.h $out/include
+    install -Dm755 example${extension} $out/bin/isocline_demo${extension}
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Portable GNU Readline alternative";
+    homepage = "https://github.com/daanx/isocline";
+    license = lib.licenses.mit;
+    mainProgram = "isocline_demo${extension}";
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ jinser ];
+  };
+})
