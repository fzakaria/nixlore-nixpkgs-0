From: "Tyler Cook" <10459406+cilki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v-analyzer: init at 0.0.6-unstable-2025-12-26
Date: Thu, 17 Jul 2025 02:01:18 +0000
Message-ID: <425973.patch.f159519e8362@nixpkgs.nixlore.dev>
In-Reply-To: <425973@nixpkgs.nixlore.dev>
References: <425973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425973/commits/f159519e8362ce1392aa08294be9d1e0caad3b48
X-GitHub-Login: cilki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/v-/v-analyzer/package.nix | 53 ++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/v-/v-analyzer/package.nix

diff --git a/pkgs/by-name/v-/v-analyzer/package.nix b/pkgs/by-name/v-/v-analyzer/package.nix
new file mode 100644
index 000000000000..6ddacc3ec783
--- /dev/null
+++ b/pkgs/by-name/v-/v-analyzer/package.nix
@@ -0,0 +1,53 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+  vlang,
+  writableTmpDirAsHomeHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "v-analyzer";
+  version = "0.0.6-unstable-2025-12-26";
+
+  src = fetchFromGitHub {
+    owner = "vlang";
+    repo = "v-analyzer";
+    rev = "5f6c9c414f6e1ca3b991830c2d32b4cb83bef383";
+    fetchSubmodules = true;
+    hash = "sha256-CnwTLaPlqJ7gBOPqbtyieRtwVJ1Em7xIQoEztmg5At0=";
+  };
+
+  nativeBuildInputs = [
+    vlang
+    writableTmpDirAsHomeHook
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir -p bin
+    v -prod . -o bin/v-analyzer
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp bin/v-analyzer $out/bin/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "vlang language server, for all your editing needs like go-to-definition, code completion, type hints, and more";
+    homepage = "https://github.com/vlang/v-analyzer";
+    changelog = "https://github.com/vlang/v-analyzer/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ cilki ];
+    platforms = lib.platforms.unix;
+    mainProgram = "v-analyzer";
+  };
+})
