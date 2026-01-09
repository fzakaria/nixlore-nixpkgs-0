From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fuzpad: init at 2.05.00
Date: Fri, 09 Jan 2026 02:00:29 +0000
Message-ID: <478258.patch.b8dcec81da69@nixpkgs.nixlore.dev>
In-Reply-To: <478258@nixpkgs.nixlore.dev>
References: <478258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478258/commits/b8dcec81da69605f8a1711aea0ea0d09680f9728
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/fuzpad/package.nix            | 63 +++++++++++++++++++
 .../remove-hardcoded-shell-variable.patch     | 12 ++++
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/fu/fuzpad/package.nix
 create mode 100644 pkgs/by-name/fu/fuzpad/remove-hardcoded-shell-variable.patch

diff --git a/pkgs/by-name/fu/fuzpad/package.nix b/pkgs/by-name/fu/fuzpad/package.nix
new file mode 100644
index 000000000000..3d68a396af87
--- /dev/null
+++ b/pkgs/by-name/fu/fuzpad/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  fzf,
+  git,
+  coreutils,
+  findutils,
+  gnused,
+  gnugrep,
+  bash,
+  makeWrapper,
+}:
+
+let
+  wrapperPath = lib.makeBinPath [
+    fzf
+    git
+    coreutils
+    findutils
+    gnused
+    gnugrep
+  ];
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "fuzpad";
+  version = "2.05.00";
+
+  src = fetchFromGitHub {
+    owner = "JianZcar";
+    repo = "FuzPad";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-cqZvJtQbSEMoXVbAOy+aE33IUfwUuzvNIzNuOLf4pwU=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = [ bash ];
+
+  patches = [
+    ./remove-hardcoded-shell-variable.patch
+  ];
+
+  installPhase = ''
+    install -m755 -Dt $out/bin bin/fuzpad
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/fuzpad --prefix PATH : "${wrapperPath}"
+  '';
+
+  meta = {
+    description = "Minimalistic note taking solution powered by fzf";
+    homepage = "https://github.com/JianZcar/FuzPad";
+    changelog = "https://github.com/JianZcar/FuzPad/releases/tag/${finalAttrs.version}";
+    maintainers = with lib.maintainers; [
+      nicknb
+    ];
+    mainProgram = "fuzpad";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/fu/fuzpad/remove-hardcoded-shell-variable.patch b/pkgs/by-name/fu/fuzpad/remove-hardcoded-shell-variable.patch
new file mode 100644
index 000000000000..44e104da9072
--- /dev/null
+++ b/pkgs/by-name/fu/fuzpad/remove-hardcoded-shell-variable.patch
@@ -0,0 +1,12 @@
+diff --git a/bin/fuzpad b/bin/fuzpad
+index 8dd33a6..be90e34 100755
+--- a/bin/fuzpad
++++ b/bin/fuzpad
+@@ -1,7 +1,5 @@
+ #!/bin/bash
+ 
+-SHELL=/bin/bash # Set the SHELL environment variable, fixes POSIX-incompatible shells
+-
+ # Set where notes are stored
+ # By default, will store at $FUZPAD_DIR if the variable is already set
+ # else will try to store under the $XDG_DATA_HOME directory if it is set,
