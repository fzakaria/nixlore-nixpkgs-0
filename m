From: "viitorags" <vitorgabriels1000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pokemon-colorscripts: 0-unstable-2024-10-19
Date: Mon, 04 Aug 2025 19:11:29 +0000
Message-ID: <431000.patch.2c8adb01de47@nixpkgs.nixlore.dev>
In-Reply-To: <431000@nixpkgs.nixlore.dev>
References: <431000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431000/commits/2c8adb01de4777f376a4685ff8e8ba356519fc0b
X-GitHub-Login: viitorags
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fix nixpkgs-vet issues (e.g., maintainers)
- Apply review suggestions (SRI hash, version string, substituteInPlace, etc.)
- Fix installPhase by using runHook
- Update to a more recent commit
---
 .../po/pokemon-colorscripts/package.nix       | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/po/pokemon-colorscripts/package.nix

diff --git a/pkgs/by-name/po/pokemon-colorscripts/package.nix b/pkgs/by-name/po/pokemon-colorscripts/package.nix
new file mode 100644
index 000000000000..635734fdda2e
--- /dev/null
+++ b/pkgs/by-name/po/pokemon-colorscripts/package.nix
@@ -0,0 +1,44 @@
+{
+  stdenv,
+  fetchFromGitLab,
+  lib,
+  python3,
+}:
+
+stdenv.mkDerivation {
+  pname = "pokemon-colorscripts";
+  version = "0-unstable-2024-10-19";
+
+  src = fetchFromGitLab {
+    owner = "phoneybadger";
+    repo = "pokemon-colorscripts";
+    rev = "5802ff67520be2ff6117a0abc78a08501f6252ad";
+    hash = "sha256-gKVmpHKt7S2XhSxLDzbIHTjJMoiIk69Fch202FZffqU=";
+  };
+
+  buildInputs = [
+    python3
+  ];
+
+  postPatch = ''
+    patchShebangs --build ./install.sh
+    substituteInPlace install.sh --replace-fail "/usr/local" "$out"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/bin"
+    ./install.sh
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Scripts for Pokémon color manipulation";
+    homepage = "https://gitlab.com/phoneybadger/pokemon-colorscripts";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.viitorags ];
+    mainProgram = "pokemon-colorscripts";
+  };
+}
