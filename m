From: "Cole Michaels" <cmichaelsd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] warlock: init at 0.1.2
Date: Wed, 07 Oct 2026 23:57:43 +0000
Message-ID: <571547.patch.64bd03fc3ece@nixpkgs.nixlore.dev>
In-Reply-To: <571547@nixpkgs.nixlore.dev>
References: <571547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571547/commits/64bd03fc3ecea755ead4087b6859f61ae462fee8
X-GitHub-Login: asinglesprinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/wa/warlock/package.nix | 55 +++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/wa/warlock/package.nix

diff --git a/pkgs/by-name/wa/warlock/package.nix b/pkgs/by-name/wa/warlock/package.nix
new file mode 100644
index 000000000000..8a7d4575a37e
--- /dev/null
+++ b/pkgs/by-name/wa/warlock/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  gitMinimal,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "warlock";
+  version = "0.1.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Genetic-Pottery";
+    repo = "warlock";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xt3waRTEAsauCDTnYCj8gKOJMToSq6tpJL60UhrHEcg=";
+  };
+
+  cargoHash = "sha256-5kLF1wvsrhsCmlS5PmM9eLivOoLS2276e5RA8x2banE=";
+
+  cargoBuildFlags = [
+    "--package"
+    "warlock-tui"
+  ];
+  cargoTestFlags = [ "--workspace" ];
+
+  nativeCheckInputs = [ gitMinimal ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal UI that keeps AI-readable documentation of a codebase current";
+    longDescription = ''
+      Warlock writes a .warlock.md document for each directory of a
+      repository and tracks whether each one is still true of the code
+      beside it. It can also file briefs to Linear, cut them into tickets,
+      and work tickets to pull requests.
+
+      Warlock runs the `claude` command-line tool at runtime, which this
+      package does not provide.
+    '';
+    homepage = "https://github.com/Genetic-Pottery/warlock";
+    changelog = "https://github.com/Genetic-Pottery/warlock/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ asinglesprinkle ];
+    mainProgram = "warlock";
+  };
+})
