From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode-claude-auth: init at 0.5.5
Date: Fri, 20 Mar 2026 12:54:45 +0000
Message-ID: <501625.patch.134297ae30c7@nixpkgs.nixlore.dev>
In-Reply-To: <501625@nixpkgs.nixlore.dev>
References: <501625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501625/commits/134297ae30c7c833af66ebe1d5c1a8f9fbb8283f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../op/opencode-claude-auth/package.nix       | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/op/opencode-claude-auth/package.nix

diff --git a/pkgs/by-name/op/opencode-claude-auth/package.nix b/pkgs/by-name/op/opencode-claude-auth/package.nix
new file mode 100644
index 000000000000..24ada2f9b246
--- /dev/null
+++ b/pkgs/by-name/op/opencode-claude-auth/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "opencode-claude-auth";
+  version = "0.5.5";
+
+  src = fetchFromGitHub {
+    owner = "griffinmartin";
+    repo = "opencode-claude-auth";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ntqMpyXOyOvtZVbe5nZmQ3COxW3kM7IG8CCUbGWYYEk=";
+  };
+
+  npmDepsHash = "sha256-j4h/PUVWcgW9XRnaUqpMSdfb9TZtQfp1cOfxwG4FX5A=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "OpenCode plugin that uses your existing Claude Code credentials";
+    homepage = "https://github.com/griffinmartin/opencode-claude-auth";
+    changelog = "https://github.com/griffinmartin/opencode-claude-auth/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    platforms = lib.platforms.all;
+  };
+})
