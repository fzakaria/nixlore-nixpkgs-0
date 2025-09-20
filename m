From: "Alan Pearce" <alan@alanpearce.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] projectdo: init at 1.0.0
Date: Sat, 20 Sep 2025 17:14:21 +0000
Message-ID: <444704.patch.5b4f12190987@nixpkgs.nixlore.dev>
In-Reply-To: <444704@nixpkgs.nixlore.dev>
References: <444704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444704/commits/5b4f121909875954fd6fa396ccfdaa5d77c86ba4
X-GitHub-Login: alinnow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/projectdo/package.nix | 59 +++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/pr/projectdo/package.nix

diff --git a/pkgs/by-name/pr/projectdo/package.nix b/pkgs/by-name/pr/projectdo/package.nix
new file mode 100644
index 000000000000..66672310050c
--- /dev/null
+++ b/pkgs/by-name/pr/projectdo/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  ncurses,
+  nodejs,
+  bun,
+  pnpm,
+  yarn,
+  just,
+  nix,
+  nix-update-script,
+}:
+stdenv.mkDerivation rec {
+  pname = "projectdo";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "paldepind";
+    repo = "projectdo";
+    rev = "v${version}";
+    hash = "sha256-bdSwpfHipL1fuXjvVifaKNV477JENYu7SxKMpk3ZP6o=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  doCheck = true;
+  checkPhase = ''
+    make test
+  '';
+
+  nativeCheckInputs = [
+    bun
+    ncurses # for `tput`
+    nodejs
+    pnpm
+    yarn
+    just
+    nix
+  ];
+
+  installPhase = ''
+    make PREFIX=$out install
+    install -D functions/* -t $out/share/fish/vendor_functions.d
+    install -D completions/* -t $out/share/fish/vendor_completions.d
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Context-aware single-letter project commands to speed up your terminal workflow";
+    homepage = "https://github.com/paldepind/projectdo";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ alanpearce ];
+    mainProgram = "projectdo";
+    platforms = lib.platforms.all;
+  };
+}
