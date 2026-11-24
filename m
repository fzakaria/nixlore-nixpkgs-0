From: "Circuit-Overtime" <ayushman.elixpo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plum: init at 2.2.0
Date: Tue, 24 Nov 2026 08:51:18 +0000
Message-ID: <592489.patch.fa730b9ddccb@nixpkgs.nixlore.dev>
In-Reply-To: <592489@nixpkgs.nixlore.dev>
References: <592489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592489/commits/fa730b9ddccbfb63f544bed82eac81c004a8d841
X-GitHub-Login: Circuit-Overtime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plum/package.nix | 47 ++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/pl/plum/package.nix

diff --git a/pkgs/by-name/pl/plum/package.nix b/pkgs/by-name/pl/plum/package.nix
new file mode 100644
index 000000000000..247ba9258c6a
--- /dev/null
+++ b/pkgs/by-name/pl/plum/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "plum";
+  version = "2.2.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "plumlang";
+    repo = "plumlang";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-th1RCqG5UnJ/pgvNCkLeNbUImRjLU7vvvp3vsP1UNeM=";
+  };
+
+  # The Makefile asks git for the commit `plum version` prints; there is no
+  # .git in the source, so give it the tag.
+  makeFlags = [ "COMMIT=${finalAttrs.src.tag}" ];
+
+  enableParallelBuilding = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 plum "$out/bin/plum"
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
+  meta = {
+    description = "Small, fast, memory-safe programming language";
+    homepage = "https://plum.elixpo.com";
+    changelog = "https://github.com/plumlang/plumlang/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    mainProgram = "plum";
+    maintainers = with lib.maintainers; [ Circuit-Overtime ];
+    platforms = lib.platforms.unix;
+  };
+})
