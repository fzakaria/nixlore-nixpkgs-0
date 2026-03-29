From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fakedir: init at 0-unstable-2025-12-02
Date: Sun, 29 Mar 2026 15:05:48 +0000
Message-ID: <504715.patch.ab22320f8e7e@nixpkgs.nixlore.dev>
In-Reply-To: <504715@nixpkgs.nixlore.dev>
References: <504715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504715/commits/ab22320f8e7e7593801e17c0d577b6798bf83afb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8a1aa2d5ee640fdceb552f1816b0b3c22028baae)
---
 pkgs/by-name/fa/fakedir/package.nix | 40 +++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/fa/fakedir/package.nix

diff --git a/pkgs/by-name/fa/fakedir/package.nix b/pkgs/by-name/fa/fakedir/package.nix
new file mode 100644
index 000000000000..4103cc9c7133
--- /dev/null
+++ b/pkgs/by-name/fa/fakedir/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fakedir";
+  version = "0-unstable-2025-12-02";
+
+  src = fetchFromGitHub {
+    owner = "nixie-dev";
+    repo = "fakedir";
+    rev = "82bfac1f58a76f56fc4ef928982f507e01c552a5";
+    hash = "sha256-wPseLfbRffX0Pr4TxJh59cmuY1OEfSDTvM2KrORafKs=";
+  };
+
+  CFLAGS = "-Ofast -DSTRIP_DEBUG";
+
+  installPhase = ''
+    install -Dm755 libfakedir.dylib $out/lib/libfakedir.dylib
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version=branch"
+      "--version-regex=(0-unstable-.*)"
+    ];
+  };
+
+  meta = {
+    description = "Substitutes a directory elsewhere on macOS by replacing system calls";
+    homepage = "https://github.com/nixie-dev/fakedir";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ eveeifyeve ];
+    mainProgram = "fakedir";
+    platforms = lib.platforms.darwin;
+  };
+})
