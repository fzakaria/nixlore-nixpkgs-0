From: "Ilya Epifanov" <mail@ilya.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llmwiki-tooling: init at 0.1.1
Date: Wed, 10 Jun 2026 18:11:18 +0000
Message-ID: <530451.patch.754767192c76@nixpkgs.nixlore.dev>
In-Reply-To: <530451@nixpkgs.nixlore.dev>
References: <530451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530451/commits/754767192c764f430d0405573a008bd238312ddc
X-GitHub-Login: ilya-epifanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llmwiki-tooling/package.nix | 33 +++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ll/llmwiki-tooling/package.nix

diff --git a/pkgs/by-name/ll/llmwiki-tooling/package.nix b/pkgs/by-name/ll/llmwiki-tooling/package.nix
new file mode 100644
index 000000000000..212d4f4ed5a9
--- /dev/null
+++ b/pkgs/by-name/ll/llmwiki-tooling/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "llmwiki-tooling";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "ilya-epifanov";
+    repo = "llmwiki-tooling";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dW3YToi8IWg6iUrQ7esWHgJCz55aU9s+6f0CvnVh/RU=";
+  };
+
+  cargoHash = "sha256-9JTFYRhPEtFUx58t3P6X3sG6yC5FZfjoIpIYZCQJf88=";
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "CLI for managing LLM-wikis with Obsidian-style wikilinks";
+    homepage = "https://github.com/ilya-epifanov/llmwiki-tooling";
+    changelog = "https://github.com/ilya-epifanov/llmwiki-tooling/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ ilya-epifanov ];
+    mainProgram = "llmwiki-tool";
+  };
+})
