From: "sharpchen" <rui.chen.sharp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fsharplint: init at 0.27.0
Date: Fri, 15 Aug 2025 08:22:34 +0000
Message-ID: <433932.patch.f2268359d34c@nixpkgs.nixlore.dev>
In-Reply-To: <433932@nixpkgs.nixlore.dev>
References: <433932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433932/commits/f2268359d34c62fb91656f403393f3a973bd6ec7
X-GitHub-Login: sharpchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fsharplint/package.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/by-name/fs/fsharplint/package.nix

diff --git a/pkgs/by-name/fs/fsharplint/package.nix b/pkgs/by-name/fs/fsharplint/package.nix
new file mode 100644
index 000000000000..679d65435bb4
--- /dev/null
+++ b/pkgs/by-name/fs/fsharplint/package.nix
@@ -0,0 +1,24 @@
+{
+  buildDotnetGlobalTool,
+  lib,
+}:
+
+buildDotnetGlobalTool {
+  pname = "fsharplint";
+  nugetName = "dotnet-fsharplint";
+  version = "0.27.0";
+  executables = "dotnet-fsharplint";
+  nugetHash = "sha256-VXgCDoQad1p8K1zyw4ZynqwX8UB7F6NLXh13DafzYGw=";
+  useDotnetFromEnv = true;
+  strictDeps = true;
+  __structuredAttrs = true;
+  meta = {
+    description = "Lint tool for F#";
+    homepage = "https://github.com/fsprojects/FSharpLint";
+    changelog = "https://github.com/fsprojects/FSharpLint/blob/master/CHANGELOG.md";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ sharpchen ];
+    mainProgram = "dotnet-fsharplint";
+  };
+}
