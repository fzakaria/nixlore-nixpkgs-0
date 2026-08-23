From: "Dale Morgan" <mail@dalemorgan.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] once: init at 0.4.0
Date: Sun, 23 Aug 2026 22:49:53 +0000
Message-ID: <555883.patch.7b409e9f61fb@nixpkgs.nixlore.dev>
In-Reply-To: <555883@nixpkgs.nixlore.dev>
References: <555883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555883/commits/7b409e9f61fb1e437ff67b016f832b622b151f36
X-GitHub-Login: declarative-dale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 maintainers/maintainer-list.nix  |  6 ++++++
 pkgs/by-name/on/once/package.nix | 37 ++++++++++++++++++++++++++++++++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/on/once/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 28211810b4aa..4c02418cf63a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6749,6 +6749,12 @@
     github = "MadelineBaggins";
     githubId = 57464835;
   };
+  declarative-dale = {
+    name = "Dale Morgan";
+    email = "uptapped@protonmail.ch";
+    github = "declarative-dale";
+    githubId = 52590374;
+  };
   deeengan = {
     github = "deeengan";
     githubId = 87693324;
diff --git a/pkgs/by-name/on/once/package.nix b/pkgs/by-name/on/once/package.nix
new file mode 100644
index 000000000000..1fd5fede925d
--- /dev/null
+++ b/pkgs/by-name/on/once/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "once";
+  version = "0.4.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "closure-labs";
+    repo = "once";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-W/yA/0+USGRfJLwzmR8daaD0wF6LuEOXblnO7Itlv+U=";
+  };
+
+  cargoHash = "sha256-k+xAuO8VWHDCMCsVD9jeZEq9RQYH3HLpJDfoSoUXD1Y=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Recognize accepted Nix build-trace realizations";
+    homepage = "https://github.com/closure-labs/once";
+    changelog = "https://github.com/closure-labs/once/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ declarative-dale ];
+    mainProgram = "once";
+    platforms = lib.platforms.linux;
+  };
+})
