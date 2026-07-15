From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shdoc: init at 1.4
Date: Wed, 15 Jul 2026 03:18:31 +0000
Message-ID: <542050.patch.dc3b0947a213@nixpkgs.nixlore.dev>
In-Reply-To: <542050@nixpkgs.nixlore.dev>
References: <542050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542050/commits/dc3b0947a2138a4ed544381c96c6656434027a1e
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/sh/shdoc/package.nix | 62 +++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/sh/shdoc/package.nix

diff --git a/pkgs/by-name/sh/shdoc/package.nix b/pkgs/by-name/sh/shdoc/package.nix
new file mode 100644
index 000000000000..7c59a847fa0f
--- /dev/null
+++ b/pkgs/by-name/sh/shdoc/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  gawk,
+  versionCheckHook,
+  nix-update-script,
+  installShellFiles,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "shdoc";
+  version = "1.4";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "reconquest";
+    repo = "shdoc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jJSSN9rVKsYkqCABFdtW3W3hDNfivhR+Y6axjbexwds=";
+  };
+
+  buildInputs = [ gawk ];
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postPatch = ''
+    # Skip tests
+    # Upstream takes from submodule "import.bash", of which the script imports another submodule "test-runner.bash"
+    # See https://github.com/reconquest/import.bash/blob/b8d543eadad8fc21b80e512aff83f2c7502e9ef0/import.bash#L29-L51
+    substituteInPlace Makefile \
+      --replace-fail "include vendor/github.com/reconquest/test-runner.bash/Makefile" ""
+
+    patchShebangs shdoc
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm555 shdoc -t $out/bin
+    installManPage contrib/shdoc.1
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Javadoc documentation generator for shell scripts (bash, sh, zsh)";
+    homepage = "https://github.com/reconquest/shdoc";
+    changelog = "https://github.com/reconquest/shdoc/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    mainProgram = "shdoc";
+    maintainers = with lib.maintainers; [ kangazero ];
+    platforms = gawk.meta.platforms;
+  };
+})
