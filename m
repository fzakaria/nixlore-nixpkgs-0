From: "Rayaw" <reezuzlive@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nxmgr: init at 1.0.0
Date: Wed, 04 Nov 2026 19:05:00 +0000
Message-ID: <583289.patch.a1720883679b@nixpkgs.nixlore.dev>
In-Reply-To: <583289@nixpkgs.nixlore.dev>
References: <583289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583289/commits/a1720883679beb9a4998de233976028d4306fcbe
X-GitHub-Login: homek1llua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nx/nxmgr/package.nix | 52 +++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/nx/nxmgr/package.nix

diff --git a/pkgs/by-name/nx/nxmgr/package.nix b/pkgs/by-name/nx/nxmgr/package.nix
new file mode 100644
index 000000000000..89fc68be8707
--- /dev/null
+++ b/pkgs/by-name/nx/nxmgr/package.nix
@@ -0,0 +1,52 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, python3
+, makeWrapper
+}:
+
+stdenv.mkDerivation rec {
+  pname = "nxmgr";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "homek1llua";
+    repo = "nxmgr";
+    rev = "v${version}";
+    hash = "sha256-9RxsPNakaTmROoNUZFcq2sGqIWWv5AIwEv58HFewp4M=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ python3 ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/nxmgr $out/bin $out/share/bash-completion/completions
+
+    cp -r nixos_pkg main.py $out/lib/nxmgr/
+    cp completions/pkg.bash $out/share/bash-completion/completions/pkg
+
+    cat << 'EOF' > $out/bin/pkg
+    #!/bin/sh
+    exec @python@/bin/python3 @out@/lib/nxmgr/main.py "$@"
+    EOF
+    substituteInPlace $out/bin/pkg \
+      --subst-var out \
+      --subst-var-by python ${python3}
+    chmod +x $out/bin/pkg
+
+    ln -s pkg $out/bin/nx
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A fast, declarative CLI package manager for NixOS";
+    homepage = "https://github.com/homek1llua/nxmgr";
+    license = licenses.mit;
+    maintainers = [ ];
+    platforms = platforms.linux;
+    mainProgram = "pkg";
+  };
+}
\ No newline at end of file
