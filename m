From: "conao3" <conao3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cosense-cli: init at 1.17.0
Date: Fri, 17 Jul 2026 05:58:56 +0000
Message-ID: <542818.patch.f5bd3ca6af7d@nixpkgs.nixlore.dev>
In-Reply-To: <542818@nixpkgs.nixlore.dev>
References: <542818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542818/commits/f5bd3ca6af7dc8b0f02fc3e06a23ba0fcbb9f483
X-GitHub-Login: conao3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosense-cli/package.nix | 43 +++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/co/cosense-cli/package.nix

diff --git a/pkgs/by-name/co/cosense-cli/package.nix b/pkgs/by-name/co/cosense-cli/package.nix
new file mode 100644
index 000000000000..98571343bee9
--- /dev/null
+++ b/pkgs/by-name/co/cosense-cli/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nodejs_24,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "cosense-cli";
+  version = "1.17.0";
+
+  src = fetchFromGitHub {
+    owner = "helpfeel";
+    repo = "cosense-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QT255tMgK96joW+NdrNoa7O/BWG9vs21lBJ21S6JCtk=";
+  };
+
+  nodejs = nodejs_24;
+
+  npmDepsHash = "sha256-VnLLjvK4GdCIcSzj3X8FcxlZ8xH+T84AX+Ps7Tr5BWo=";
+
+  __structuredAttrs = true;
+
+  dontNpmBuild = true;
+
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI for reading, searching, and editing Cosense (formerly Scrapbox) pages";
+    homepage = "https://github.com/helpfeel/cosense-cli";
+    changelog = "https://github.com/helpfeel/cosense-cli/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ conao3 ];
+    mainProgram = "cosense";
+  };
+})
