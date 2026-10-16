From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nadesiko3: init at 3.8.9
Date: Fri, 16 Oct 2026 09:01:47 +0000
Message-ID: <574768.patch.d04d37bdab8f@nixpkgs.nixlore.dev>
In-Reply-To: <574768@nixpkgs.nixlore.dev>
References: <574768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574768/commits/d04d37bdab8f4e63ee5cb233ae9e77dcde62883a
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nadesiko3/package.nix | 47 +++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/na/nadesiko3/package.nix

diff --git a/pkgs/by-name/na/nadesiko3/package.nix b/pkgs/by-name/na/nadesiko3/package.nix
new file mode 100644
index 000000000000..07ce1241c521
--- /dev/null
+++ b/pkgs/by-name/na/nadesiko3/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  nix-update-script,
+  buildNpmPackage,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+buildNpmPackage (finalAttrs: {
+  pname = "nadesiko3";
+  version = "3.8.9";
+
+  src = fetchFromGitHub {
+    owner = "kujirahand";
+    repo = "nadesiko3";
+    tag = finalAttrs.version;
+    hash = "sha256-K6LjsOPWEBKD0LEj7Sa5e+9kDJJeexbcwqtwv/yDQSw=";
+  };
+
+  npmDepsHash = "sha256-a0BrvWz5/q412ALlvlhxq/AJA+u7DLemt+s8ef0WOVw=";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace package.json \
+      --replace-fail \
+      "\"build:command\": \"cross-env REPORT_ERR=1 npm run check:command && cross-env REPORT_ERR=1 node src/cnako3.mjs batch/build_command.nako3 && node batch/generate_command_list.mjs\"," \
+      "\"build:command\": \"npm run check:command && node src/cnako3.mjs batch/build_command.nako3 && node batch/generate_command_list.mjs\","
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Japanese Programming Language Nadesiko v3 (JavaScript/TypeScript)";
+    homepage = "https://nadesi.com/";
+    changelog = "https://github.com/kujirahand/nadesiko3/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      kangazero
+    ];
+    mainProgram = "cnako3";
+  };
+})
