From: "Barrett Ruth" <br.barrettruth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pytest-language-server: init at 0.21.1
Date: Mon, 02 Mar 2026 20:24:20 +0000
Message-ID: <495940.patch.f12ac20774f9@nixpkgs.nixlore.dev>
In-Reply-To: <495940@nixpkgs.nixlore.dev>
References: <495940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495940/commits/f12ac20774f9aa81e85f47a9abd52104f570ad14
X-GitHub-Login: barrettruth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../py/pytest-language-server/package.nix     | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/py/pytest-language-server/package.nix

diff --git a/pkgs/by-name/py/pytest-language-server/package.nix b/pkgs/by-name/py/pytest-language-server/package.nix
new file mode 100644
index 000000000000..0cd5bf38e84b
--- /dev/null
+++ b/pkgs/by-name/py/pytest-language-server/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "pytest-language-server";
+  version = "0.21.1";
+
+  src = fetchFromGitHub {
+    owner = "bellini666";
+    repo = "pytest-language-server";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yi7NW29jKGxl6N5NVpTGArnk5cUq8/+eL6PDyWsAXlw=";
+  };
+
+  cargoHash = "sha256-cSbJYu6OVfUssNZbKGrixA1+UlOf+5/DIdXjkAKo7cQ=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Language Server Protocol implementation for pytest";
+    homepage = "https://github.com/bellini666/pytest-language-server";
+    changelog = "https://github.com/bellini666/pytest-language-server/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ barrettruth ];
+    mainProgram = "pytest-language-server";
+  };
+})
