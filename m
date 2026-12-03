From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clitest: init at 0.5.0
Date: Thu, 03 Dec 2026 17:41:44 +0000
Message-ID: <597136.patch.23110cd10b6c@nixpkgs.nixlore.dev>
In-Reply-To: <597136@nixpkgs.nixlore.dev>
References: <597136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597136/commits/23110cd10b6ce0997d9d69057bdf588fee06d8e3
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clitest/package.nix | 85 +++++++++++++++++++++++++++++
 1 file changed, 85 insertions(+)
 create mode 100644 pkgs/by-name/cl/clitest/package.nix

diff --git a/pkgs/by-name/cl/clitest/package.nix b/pkgs/by-name/cl/clitest/package.nix
new file mode 100644
index 000000000000..b2f16b916da9
--- /dev/null
+++ b/pkgs/by-name/cl/clitest/package.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  coreutils,
+  diffutils,
+  gawk,
+  makeWrapper,
+  gnugrep,
+  gnused,
+  perl,
+  writableTmpDirAsHomeHook,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "clitest";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "aureliojargas";
+    repo = "clitest";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-DdIX9kL1NhHOefJgdLx7DlWfbswAcmvcuNAvAr4z1bg=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  doCheck = true;
+  nativeCheckInputs = [
+    perl
+    # test/cd.sh runs a bare `cd`, which needs existing $HOME
+    writableTmpDirAsHomeHook
+  ];
+  checkPhase = ''
+    runHook preCheck
+    # SIGPIPE is ignored in the build sandbox, so commands cut off
+    # by `head` print "Broken pipe" to stderr.
+    substituteInPlace test.md \
+      --replace-fail \
+        'test/option-debug-color.sh | head -n 3' \
+        'test/option-debug-color.sh 2>/dev/null | head -n 3'
+    sh ./clitest --first --progress none test.md
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 clitest -t $out/bin
+    wrapProgram $out/bin/clitest \
+        --prefix PATH : ${
+          lib.makeBinPath [
+            coreutils
+            diffutils
+            gawk
+            gnugrep
+            gnused
+            perl
+          ]
+        }
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command line tester that runs shell sessions documented in text files";
+    homepage = "https://github.com/aureliojargas/clitest";
+    changelog = "https://github.com/aureliojargas/clitest/releases/tag/${finalAttrs.version}";
+    mainProgram = "clitest";
+    license = with lib.licenses; [ mit ];
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
