From: "V. Luna" <git@luna.ht>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] uxn2: init at 1.0-unstable-2026-09-16
Date: Sat, 19 Sep 2026 04:00:09 +0000
Message-ID: <564777.patch.af605acdb7e4@nixpkgs.nixlore.dev>
In-Reply-To: <564777@nixpkgs.nixlore.dev>
References: <564777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564777/commits/af605acdb7e458819b8db5474ae7df7b0a50c4cc
X-GitHub-Login: vkluna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ux/uxn2/package.nix | 59 ++++++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/ux/uxn2/package.nix

diff --git a/pkgs/by-name/ux/uxn2/package.nix b/pkgs/by-name/ux/uxn2/package.nix
new file mode 100644
index 000000000000..a3e907f8dcba
--- /dev/null
+++ b/pkgs/by-name/ux/uxn2/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchFromSourcehut,
+  SDL2,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "uxn2";
+  version = "1.0-unstable-2026-09-16";
+
+  src = fetchFromSourcehut {
+    owner = "~rabbits";
+    repo = "uxn2";
+    rev = "4ec66b5df3e9e31968f795b6bba17ec42068e6c6";
+    hash = "sha256-Ukm+QTaKFc5b2w4S3837AN1bZtorx7zJlDVfXQaH/ow=";
+  };
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  nativeBuildInputs = [
+    SDL2
+  ];
+
+  buildInputs = [
+    SDL2
+  ];
+
+  strictDeps = true;
+
+  buildFlags = [ "bin/uxn2" ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 bin/uxn2 $out/bin/uxn2
+    install -Dm644 doc/man/uxntal.7 $man/share/man/man7/uxntal.7
+    runHook postInstall
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    homepage = "https://git.sr.ht/~rabbits/uxn2";
+    description = "Varvara Ordinator, written in C89(SDL2)";
+    longDescription = ''
+      A graphical emulator for the Varvara Computer, written in C99(SDL2).
+    '';
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ vkluna ];
+    mainProgram = "uxn2";
+    inherit (SDL2.meta) platforms;
+  };
+})
