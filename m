From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agent-browser: init at 0.20.11
Date: Mon, 16 Mar 2026 13:29:37 +0000
Message-ID: <500403.patch.491a4bc6d0a6@nixpkgs.nixlore.dev>
In-Reply-To: <500403@nixpkgs.nixlore.dev>
References: <500403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500403/commits/491a4bc6d0a669ff7b5f2f75a626e77b394c552a
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 4.6 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/ag/agent-browser/package.nix | 32 +++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ag/agent-browser/package.nix

diff --git a/pkgs/by-name/ag/agent-browser/package.nix b/pkgs/by-name/ag/agent-browser/package.nix
new file mode 100644
index 000000000000..121639d772a0
--- /dev/null
+++ b/pkgs/by-name/ag/agent-browser/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "agent-browser";
+  version = "0.20.11";
+
+  src = fetchFromGitHub {
+    owner = "vercel-labs";
+    repo = "agent-browser";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-erjY+FWrDzw1Aj4SpsJdhHnbKF06CH0NFfggRVJDbYA=";
+  };
+
+  sourceRoot = "source/cli";
+
+  cargoHash = "sha256-NKRznFnroy1QuRecUaAqpCngvFKP7wLdy0wVFrYYI+c=";
+
+  # Tests require env vars and filesystem access unavailable in the sandbox
+  doCheck = false;
+
+  meta = {
+    description = "Fast browser automation CLI for AI agents";
+    homepage = "https://github.com/vercel-labs/agent-browser";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ domenkozar ];
+    mainProgram = "agent-browser";
+  };
+})
