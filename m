From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] narchive: init at 1.0.2
Date: Sat, 14 Nov 2026 03:39:39 +0000
Message-ID: <587949.patch.91ece2321683@nixpkgs.nixlore.dev>
In-Reply-To: <587949@nixpkgs.nixlore.dev>
References: <587949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587949/commits/91ece2321683249494b93bb2637a1b65e724894e
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/narchive/deps.json   | 12 ++++++++
 pkgs/by-name/na/narchive/package.nix | 44 ++++++++++++++++++++++++++++
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/na/narchive/deps.json
 create mode 100644 pkgs/by-name/na/narchive/package.nix

diff --git a/pkgs/by-name/na/narchive/deps.json b/pkgs/by-name/na/narchive/deps.json
new file mode 100644
index 000000000000..28cc37fb731e
--- /dev/null
+++ b/pkgs/by-name/na/narchive/deps.json
@@ -0,0 +1,12 @@
+[
+  {
+    "pname": "McMaster.Extensions.CommandLineUtils",
+    "version": "2.2.5",
+    "hash": "sha256-nLbooxhFuyXDtlaClO7HayjKbv8OQYPvikB2dAiXqoo="
+  },
+  {
+    "pname": "System.ComponentModel.Annotations",
+    "version": "4.4.1",
+    "hash": "sha256-8NZ0tWPqRYf3ovkn4OQapGsHeseEYKg91nqZAU33hrQ="
+  }
+]
diff --git a/pkgs/by-name/na/narchive/package.nix b/pkgs/by-name/na/narchive/package.nix
new file mode 100644
index 000000000000..ea72b33e4e51
--- /dev/null
+++ b/pkgs/by-name/na/narchive/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildDotnetModule,
+  dotnetCorePackages,
+  nix-update-script,
+}:
+
+buildDotnetModule (finalAttrs: {
+  pname = "narchive";
+  version = "1.0.2";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "nickworonekin";
+    repo = "narchive";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NidYpFIKm9j5krFRioSWegBkSoL3ixrfLWzmVF/Xc58=";
+  };
+
+  doCheck = false;
+
+  dotnet-runtime = dotnetCorePackages.runtime_10_0;
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+
+  dotnetFlags = [ "-p:TargetFramework=net10.0" ];
+
+  executables = [ "Narchive" ];
+  nugetDeps = ./deps.json;
+  projectFile = "src/Narchive/Narchive.csproj";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command-line tool for creating and extracting NARC archives used in Nintendo DS games";
+    homepage = "https://github.com/nickworonekin/narchive";
+    changelog = "https://github.com/nickworonekin/narchive/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ keenanweaver ];
+    mainProgram = "Narchive";
+  };
+})
