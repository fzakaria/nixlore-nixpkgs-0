From: "Matthew Charles Busel" <mattbusel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tokio-prompt-orchestrator: init at 2.4.2
Date: Mon, 16 Nov 2026 02:57:36 +0000
Message-ID: <588862.patch.7af38ce7a78e@nixpkgs.nixlore.dev>
In-Reply-To: <588862@nixpkgs.nixlore.dev>
References: <588862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588862/commits/7af38ce7a78e620896f68beb0e11aa2a51eca98a
X-GitHub-Login: Mattbusel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../to/tokio-prompt-orchestrator/package.nix  | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/to/tokio-prompt-orchestrator/package.nix

diff --git a/pkgs/by-name/to/tokio-prompt-orchestrator/package.nix b/pkgs/by-name/to/tokio-prompt-orchestrator/package.nix
new file mode 100644
index 000000000000..372e6034c57f
--- /dev/null
+++ b/pkgs/by-name/to/tokio-prompt-orchestrator/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tokio-prompt-orchestrator";
+  version = "2.4.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Mattbusel";
+    repo = "tokio-prompt-orchestrator";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0VZNyyYrPr6F1pyX5REV4zSmQr/JhMmnIDvxrfhvnDE=";
+  };
+
+  cargoHash = "sha256-q6bJVyP49zALbvvh9YU8MzCwDQYlMJ3/qRI8XudeAt0=";
+
+  # Upstream's .cargo/config.toml moves the target directory, which the
+  # cargo install hook does not expect.
+  postPatch = ''
+    rm .cargo/config.toml
+  '';
+
+  # Same features as the upstream install instructions; builds the
+  # `orchestrator` proxy binary.
+  buildFeatures = [
+    "web-api"
+    "tantivy"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Local proxy for LLM APIs with request deduplication, a circuit breaker and spend caps";
+    homepage = "https://github.com/Mattbusel/tokio-prompt-orchestrator";
+    changelog = "https://github.com/Mattbusel/tokio-prompt-orchestrator/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mattbusel ];
+    mainProgram = "orchestrator";
+  };
+})
