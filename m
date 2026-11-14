From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] puyotools: init at 3.0.0-dev
Date: Sat, 14 Nov 2026 03:35:15 +0000
Message-ID: <587947.patch.458edf138acb@nixpkgs.nixlore.dev>
In-Reply-To: <587947@nixpkgs.nixlore.dev>
References: <587947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587947/commits/458edf138acb8d4825d0426d3da78a6fb3bcf225
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/puyotools/deps.json   | 22 ++++++++++++++
 pkgs/by-name/pu/puyotools/package.nix | 44 +++++++++++++++++++++++++++
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/pu/puyotools/deps.json
 create mode 100644 pkgs/by-name/pu/puyotools/package.nix

diff --git a/pkgs/by-name/pu/puyotools/deps.json b/pkgs/by-name/pu/puyotools/deps.json
new file mode 100644
index 000000000000..224d23faa7b5
--- /dev/null
+++ b/pkgs/by-name/pu/puyotools/deps.json
@@ -0,0 +1,22 @@
+[
+  {
+    "pname": "FormatWith",
+    "version": "3.0.1",
+    "hash": "sha256-I/ZJS7+r2Ql1gjBJszYDKo5tT9iepAtyDBhgkiTzah8="
+  },
+  {
+    "pname": "Microsoft.Extensions.FileSystemGlobbing",
+    "version": "10.0.3",
+    "hash": "sha256-rqOx0soU/fJraVEzAr+FMIPqLJZnsJx5JPvycLM55ZY="
+  },
+  {
+    "pname": "SixLabors.ImageSharp",
+    "version": "3.1.12",
+    "hash": "sha256-FR8v74w4P/1AZdW5ARW0y8zgDqLtvhxQmL1CKv68xR0="
+  },
+  {
+    "pname": "System.CommandLine",
+    "version": "2.0.3",
+    "hash": "sha256-68Kc2YjaAY3RvzS3NrgAcKF1HxmpVQUnfortHgSz/Zs="
+  }
+]
diff --git a/pkgs/by-name/pu/puyotools/package.nix b/pkgs/by-name/pu/puyotools/package.nix
new file mode 100644
index 000000000000..5ba28566ba92
--- /dev/null
+++ b/pkgs/by-name/pu/puyotools/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildDotnetModule,
+  dotnetCorePackages,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildDotnetModule (finalAttrs: {
+  pname = "puyotools";
+  version = "3.0.0-dev";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "nickworonekin";
+    repo = "puyotools";
+    tag = finalAttrs.version;
+    hash = "sha256-4V0g7ccFpemr1XUl5x95wrw6evpCBrlwX/y+VdMYP+I=";
+  };
+
+  doCheck = false;
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  dotnet-runtime = dotnetCorePackages.runtime_10_0;
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  executables = [ "PuyoToolsCli" ];
+  nugetDeps = ./deps.json;
+  projectFile = "src/PuyoTools.App.Cli/PuyoTools.App.Cli.csproj";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command-line tool for compressed files, archives and textures used in Puyo Puyo and other games";
+    homepage = "https://github.com/nickworonekin/puyotools";
+    changelog = "https://github.com/nickworonekin/puyotools/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ keenanweaver ];
+    mainProgram = "PuyoToolsCli";
+  };
+})
