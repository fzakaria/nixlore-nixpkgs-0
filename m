From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] behacked: init at 0-unstable-2018-01-04
Date: Thu, 21 May 2026 12:49:50 +0000
Message-ID: <522645.patch.92c796134a9d@nixpkgs.nixlore.dev>
In-Reply-To: <522645@nixpkgs.nixlore.dev>
References: <522645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522645/commits/92c796134a9d16da4e376df02a8bae117c527188
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/behacked/package.nix | 49 ++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/be/behacked/package.nix

diff --git a/pkgs/by-name/be/behacked/package.nix b/pkgs/by-name/be/behacked/package.nix
new file mode 100644
index 000000000000..0f0a725703ac
--- /dev/null
+++ b/pkgs/by-name/be/behacked/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  ncurses,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "behacked";
+  version = "0-unstable-2018-01-04";
+
+  src = fetchFromGitHub {
+    owner = "Pentachoron-Labs";
+    repo = "Behacked";
+    rev = "b9400899286811522a7b8d40df703872e262e731";
+    hash = "sha256-U6Io4Nyj2lFfVtBpJqbJ9WrCObVfAYj1F8WH7py+C/I=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  buildInputs = [ ncurses ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    $CC behacked.c -o behacked -lncurses
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 behacked \
+                   $out/bin/behacked
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Bejeweled inspired ncurses puzzle game";
+    homepage = "https://github.com/Pentachoron-Labs/Behacked";
+    mainProgram = "behacked";
+    license = lib.licenses.publicDomain;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
