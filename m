From: "peng0in" <peng0in@skyoasis.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] stb: init at 0-unstable-2025-10-26
Date: Mon, 16 Feb 2026 21:15:38 +0000
Message-ID: <491159.patch.0182a0b73f76@nixpkgs.nixlore.dev>
In-Reply-To: <491159@nixpkgs.nixlore.dev>
References: <491159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491159/commits/0182a0b73f7674a878c2e5a0a73ca79099f152d2
X-GitHub-Login: JulHee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stb_2025/package.nix | 56 ++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/st/stb_2025/package.nix

diff --git a/pkgs/by-name/st/stb_2025/package.nix b/pkgs/by-name/st/stb_2025/package.nix
new file mode 100644
index 000000000000..df4e93d68d2c
--- /dev/null
+++ b/pkgs/by-name/st/stb_2025/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  copyPkgconfigItems,
+  makePkgconfigItem,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "stb_2025";
+  version = "0-unstable-2025-10-26";
+
+  src = fetchFromGitHub {
+    owner = "nothings";
+    repo = "stb";
+    rev = "f1c79c02822848a9bed4315b12c8c8f3761e1296";
+    hash = "sha256-BlyXJtAI7WqXCTT3ylww8zoG0hBxaojJnQDvdQOXJPE=";
+  };
+
+  nativeBuildInputs = [ copyPkgconfigItems ];
+
+  pkgconfigItems = [
+    (makePkgconfigItem rec {
+      name = "stb";
+      version = "1";
+      cflags = [ "-I${variables.includedir}/stb" ];
+      variables = rec {
+        prefix = "${placeholder "out"}";
+        includedir = "${prefix}/include";
+      };
+      inherit (finalAttrs.meta) description;
+    })
+  ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/include/stb
+    cp *.h $out/include/stb/
+    cp *.c $out/include/stb/
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Single-file public domain libraries for C/C++";
+    homepage = "https://github.com/nothings/stb";
+    license = with lib.licenses; [
+      mit
+      # OR
+      unlicense
+    ];
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ peng0in ];
+  };
+})
