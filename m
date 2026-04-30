From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llmserve: init at 0.0.8
Date: Thu, 30 Apr 2026 09:22:23 +0000
Message-ID: <515018.patch.c2330159712e@nixpkgs.nixlore.dev>
In-Reply-To: <515018@nixpkgs.nixlore.dev>
References: <515018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515018/commits/c2330159712ee9ae4e74049982c6970683b3d1ae
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llmserve/package.nix | 34 ++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ll/llmserve/package.nix

diff --git a/pkgs/by-name/ll/llmserve/package.nix b/pkgs/by-name/ll/llmserve/package.nix
new file mode 100644
index 000000000000..e9f04e89a190
--- /dev/null
+++ b/pkgs/by-name/ll/llmserve/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "llmserve";
+  version = "0.0.8";
+
+  src = fetchFromGitHub {
+    owner = "AlexsJones";
+    repo = "llmserve";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-j4ko8AkrIOWlM1Tkl/pGMI1PzQc6yImCAZXEmO/NBko=";
+  };
+
+  cargoHash = "sha256-jwCQSm4k1YofCn2r5IX+knXbTo70bsAVHIxojeLpkqI=";
+
+  __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "TUI for serving local LLM models";
+    homepage = "https://github.com/AlexsJones/llmserve";
+    changelog = "https://github.com/AlexsJones/llmserve/blob/v${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ afh ];
+    mainProgram = "llmserve";
+  };
+})
