From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lander: init at 0-unstable-2022-08-20
Date: Sat, 27 Sep 2025 15:22:59 +0000
Message-ID: <446676.patch.ad6ed76fe042@nixpkgs.nixlore.dev>
In-Reply-To: <446676@nixpkgs.nixlore.dev>
References: <446676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446676/commits/ad6ed76fe042e286a5eb300c90b0af720cc2c00b
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lander/package.nix | 69 ++++++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/la/lander/package.nix

diff --git a/pkgs/by-name/la/lander/package.nix b/pkgs/by-name/la/lander/package.nix
new file mode 100644
index 000000000000..f6d2bcf7be21
--- /dev/null
+++ b/pkgs/by-name/la/lander/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  groff,
+  installShellFiles,
+  makeWrapper,
+  ncurses,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lander";
+  version = "0-unstable-2022-08-20";
+
+  src = fetchFromGitHub {
+    owner = "staceycampbell";
+    repo = "lander";
+    rev = "e30c175091f108efb7f70d3ae09766e7da3639ec";
+    hash = "sha256-FIt/9F5pWbU0qFalRUEIMQXNnuora81vWN6pMNr/WKg=";
+  };
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-warn 'sudo ' "" \
+      --replace-warn 'chown ' '# chown ' \
+      --replace-warn '-lcurses' '-lncurses'
+  '';
+
+  strictDeps = true;
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [
+    groff
+    installShellFiles
+    makeWrapper
+  ];
+  buildInputs = [ ncurses ];
+
+  makeFlags = [
+    "HSFILE=lander.hs"
+    "BIN=${placeholder "out"}/bin"
+  ];
+
+  preInstall = ''
+    mkdir -p $out/bin
+  '';
+
+  # Store scores in the XDG state dir and install man page
+  postInstall = ''
+    mkdir $out/libexec
+    mv $out/bin/lander $out/libexec/lander
+    makeWrapper $out/libexec/lander $out/bin/lander --run \
+      'set -e; state="''${XDG_STATE_HOME:-$HOME/.local/state}/lander"; mkdir -p "$state"; cd "$state"'
+
+    installManPage lander.6
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Classic curses-based lunar lander arcade game";
+    homepage = "https://github.com/staceycampbell/lander";
+    license = lib.licenses.gpl2Only;
+    mainProgram = "lander";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ Zaczero ];
+  };
+})
