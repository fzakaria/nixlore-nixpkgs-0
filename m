From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xonitix: init at 0-unstable-2021-07-07
Date: Sat, 16 May 2026 10:26:21 +0000
Message-ID: <520799.patch.5066664d2c8e@nixpkgs.nixlore.dev>
In-Reply-To: <520799@nixpkgs.nixlore.dev>
References: <520799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520799/commits/5066664d2c8e094308a5d4f180b146b5bbae8c55
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xonitix/package.nix | 45 +++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/xo/xonitix/package.nix

diff --git a/pkgs/by-name/xo/xonitix/package.nix b/pkgs/by-name/xo/xonitix/package.nix
new file mode 100644
index 000000000000..8c18d5287a17
--- /dev/null
+++ b/pkgs/by-name/xo/xonitix/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xonitix";
+  version = "0-unstable-2021-07-07";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "garu";
+    repo = "Xonitix";
+    rev = "8d0eba81ff0984d4f1415214c5edb5a8ab1566d0";
+    hash = "sha256-pn4WI4u1k9+CoowA+LM6uBvJgRwlYWn8yaosj4HAB6w=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    g++ -Wall -std=c++11 xonitix.cpp -o xonitix
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 xonitix $out/bin/xonitix
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Action-packed game where claim space on the line";
+    homepage = "https://github.com/garu/Xonitix";
+    mainProgram = "xonitix";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
