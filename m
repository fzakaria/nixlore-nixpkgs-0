From: "Tony Zorman" <mail@tony-zorman.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spitbol: init at 4.0f
Date: Sat, 11 Apr 2026 06:23:48 +0000
Message-ID: <508853.patch.9e14d07c2385@nixpkgs.nixlore.dev>
In-Reply-To: <508853@nixpkgs.nixlore.dev>
References: <508853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508853/commits/9e14d07c2385421c88fe58d042fd366caa48eb47
X-GitHub-Login: slotThe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spitbol/package.nix | 61 +++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/sp/spitbol/package.nix

diff --git a/pkgs/by-name/sp/spitbol/package.nix b/pkgs/by-name/sp/spitbol/package.nix
new file mode 100644
index 000000000000..812f759f735b
--- /dev/null
+++ b/pkgs/by-name/sp/spitbol/package.nix
@@ -0,0 +1,61 @@
+{
+  fetchFromGitHub,
+  installShellFiles,
+  lib,
+  nasm,
+  stdenv,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "spitbol";
+  version = "4.0f";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "spitbol";
+    repo = "x64";
+    tag = "v${version}";
+    hash = "sha256-x7TUHgx/ar8TfWkfySBsEGaMnrB4bVEeRiuqvMqYLrY=";
+  };
+
+  nativeBuildInputs = [
+    nasm
+    installShellFiles
+  ];
+
+  # Fix buflen macro collision with glibc headers
+  postPatch = ''
+    substituteInPlace osint/extern32.h \
+      --replace-fail '# define buflen 512' '# define SPITBOL_BUFLEN 512'
+  '';
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  # Bootstrap instead of using prebuilt ./bin/sbl
+  buildPhase = ''
+    runHook preBuild
+    make bootsbl
+    make BASEBOL=./bootsbl spitbol
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 sbl $out/bin/spitbol
+    installManPage spitbol.1
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "SPeedy ImplemenTation of snoBOL4";
+    homepage = "https://github.com/spitbol/x64";
+    license = lib.licenses.gpl3;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ slotThe ];
+    mainProgram = "spitbol";
+  };
+}
