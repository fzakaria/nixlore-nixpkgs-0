From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jqjq: init at 0-unstable-2026-08-02
Date: Mon, 06 Apr 2026 07:06:38 +0000
Message-ID: <507192.patch.b98e17d157e0@nixpkgs.nixlore.dev>
In-Reply-To: <507192@nixpkgs.nixlore.dev>
References: <507192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507192/commits/b98e17d157e04ea15f92cf95ab21f95123a71df6
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jq/jqjq/package.nix | 74 ++++++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/jq/jqjq/package.nix

diff --git a/pkgs/by-name/jq/jqjq/package.nix b/pkgs/by-name/jq/jqjq/package.nix
new file mode 100644
index 000000000000..4fa256aab9af
--- /dev/null
+++ b/pkgs/by-name/jq/jqjq/package.nix
@@ -0,0 +1,74 @@
+{
+  bashNonInteractive,
+  coreutils,
+  fetchFromGitHub,
+  jq,
+  jqBootstrap ? jq,
+  lib,
+  makeBinaryWrapper,
+  stdenvNoCC,
+  unstableGitUpdater,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "jqjq";
+  version = "0-unstable-2026-08-02";
+
+  src = fetchFromGitHub {
+    owner = "wader";
+    repo = "jqjq";
+    rev = "644d9650359eaef9d82bdd2cb146a54e891a0538";
+    hash = "sha256-k3mznsq2Dmbs8Dz6weSpK5rCZ91ITU0HXl0LUT4Klvk=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  # Interpreters for patchShebangs on "#!/usr/bin/env -S bash"
+  buildInputs = [
+    bashNonInteractive
+    coreutils
+  ];
+
+  # Default target of the Makefile only runs the test suite
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D jqjq.jq --target-directory="$out"/lib/jqjq
+    # jqjq runs its host jq by the name jq.  Link the chosen implementation
+    # under that name, because setting $JQ would override jqjq's own --jq
+    # option.
+    mkdir --parents "$out"/libexec/jqjq
+    ln --symbolic ${lib.getExe jqBootstrap} "$out"/libexec/jqjq/jq
+    makeWrapper "$out"/lib/jqjq/jqjq.jq \
+      "$out"/bin/${finalAttrs.meta.mainProgram} \
+      --prefix PATH : "$out"/libexec/jqjq:${lib.makeBinPath [ coreutils ]}
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    "$out"/bin/${finalAttrs.meta.mainProgram} --run-tests <jqjq.test
+
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "jq implementation in jq";
+    homepage = "https://github.com/wader/jqjq";
+    license = lib.licenses.mit;
+    mainProgram = "jqjq";
+    maintainers = with lib.maintainers; [ yiyu ];
+    platforms = lib.platforms.all;
+  };
+})
