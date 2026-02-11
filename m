From: "Sean Cairns" <sean.cairnsst@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] generate-answer-file: init at 2.2
Date: Wed, 11 Feb 2026 11:56:17 +0000
Message-ID: <489390.patch.751b46f7513c@nixpkgs.nixlore.dev>
In-Reply-To: <489390@nixpkgs.nixlore.dev>
References: <489390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489390/commits/751b46f7513c6e8211b7934d1ff29da413292b5d
X-GitHub-Login: Cairnstew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ge/generate-answer-file/deps.json | 117 ++++++++++++++++++
 .../ge/generate-answer-file/package.nix       |  45 +++++++
 2 files changed, 162 insertions(+)
 create mode 100644 pkgs/by-name/ge/generate-answer-file/deps.json
 create mode 100644 pkgs/by-name/ge/generate-answer-file/package.nix

diff --git a/pkgs/by-name/ge/generate-answer-file/deps.json b/pkgs/by-name/ge/generate-answer-file/deps.json
new file mode 100644
index 000000000000..c734406c5846
--- /dev/null
+++ b/pkgs/by-name/ge/generate-answer-file/deps.json
@@ -0,0 +1,117 @@
+[
+  {
+    "pname": "coverlet.collector",
+    "version": "6.0.4",
+    "hash": "sha256-ieiUl7G5pVKQ4V6rxhEe0ehep0/u1RBD3EAI63AQTI0="
+  },
+  {
+    "pname": "Microsoft.ApplicationInsights",
+    "version": "2.22.0",
+    "hash": "sha256-mUQ63atpT00r49ca50uZu2YCiLg3yd6r3HzTryqcuEA="
+  },
+  {
+    "pname": "Microsoft.CodeCoverage",
+    "version": "17.13.0",
+    "hash": "sha256-GKrIxeyQo5Az1mztfQgea1kGtJwonnNOrXK/0ULfu8o="
+  },
+  {
+    "pname": "Microsoft.NET.Test.Sdk",
+    "version": "17.13.0",
+    "hash": "sha256-sc2wvyV8cGm1FrNP2GGHEI584RCvRPu15erYCsgw5QY="
+  },
+  {
+    "pname": "Microsoft.Testing.Extensions.Telemetry",
+    "version": "1.6.3",
+    "hash": "sha256-DVwTXRoWHt8Ybfz1gv/TzmX6VfxaUp9lGghDEoby0dg="
+  },
+  {
+    "pname": "Microsoft.Testing.Extensions.TrxReport.Abstractions",
+    "version": "1.6.3",
+    "hash": "sha256-gv7aCP029oku6xwYKclY5hI+ewShrk4tVFbDEND4FJI="
+  },
+  {
+    "pname": "Microsoft.Testing.Extensions.VSTestBridge",
+    "version": "1.6.3",
+    "hash": "sha256-4FTZCHdI9WZwd3ejeFCVbx5O0UWLJwKJc6NduUQu0XE="
+  },
+  {
+    "pname": "Microsoft.Testing.Platform",
+    "version": "1.6.3",
+    "hash": "sha256-WJD2zC0b1jU5DRAFG3XmHiQJKdKnjDQB3xbdRmv8V9Q="
+  },
+  {
+    "pname": "Microsoft.Testing.Platform.MSBuild",
+    "version": "1.6.3",
+    "hash": "sha256-JK8l4K4uSO6mgsZ6Lo/Sv4VjaLGZjD5g/oZYy0iAYDs="
+  },
+  {
+    "pname": "Microsoft.TestPlatform.ObjectModel",
+    "version": "17.13.0",
+    "hash": "sha256-6S0fjfj8vA+h6dJVNwLi6oZhYDO/I/6hBZaq2VTW+Uk="
+  },
+  {
+    "pname": "Microsoft.TestPlatform.TestHost",
+    "version": "17.13.0",
+    "hash": "sha256-L/CJzou7dhmShUgXq3aXL3CaLTJll17Q+JY2DBdUUpo="
+  },
+  {
+    "pname": "MSTest.Analyzers",
+    "version": "3.8.3",
+    "hash": "sha256-/Nf6E5zQib741BKu4IwRBz36lW9+krWLy2904MT3O1M="
+  },
+  {
+    "pname": "MSTest.TestAdapter",
+    "version": "3.8.3",
+    "hash": "sha256-pBfg41vnc9z1W2uMuXRUnulGycyXJpBATsBHEiOi9mg="
+  },
+  {
+    "pname": "MSTest.TestFramework",
+    "version": "3.8.3",
+    "hash": "sha256-3dhd6vk2KdMwe+JNSoUZZ4+P04jPKBl3HTuc9ZXBTlw="
+  },
+  {
+    "pname": "Newtonsoft.Json",
+    "version": "13.0.1",
+    "hash": "sha256-K2tSVW4n4beRPzPu3rlVaBEMdGvWSv/3Q1fxaDh4Mjo="
+  },
+  {
+    "pname": "Ookii.BinarySize",
+    "version": "1.2.0",
+    "hash": "sha256-RJh18XANSBanOixPteZZe3m5oBcr4RkLxUlm++jmhWg="
+  },
+  {
+    "pname": "Ookii.CommandLine",
+    "version": "5.0.0",
+    "hash": "sha256-9iSS/YaB+rwChSn0PLUZXiBWDqJ4GyjnETwmemNG8b8="
+  },
+  {
+    "pname": "Ookii.Common",
+    "version": "1.0.0",
+    "hash": "sha256-u8J6JSAOp2gJBsmu9ZjiSgipoXOVpseqtYf38tlnN3g="
+  },
+  {
+    "pname": "System.Diagnostics.DiagnosticSource",
+    "version": "5.0.0",
+    "hash": "sha256-6mW3N6FvcdNH/pB58pl+pFSCGWgyaP4hfVtC/SMWDV4="
+  },
+  {
+    "pname": "System.IO.Pipelines",
+    "version": "9.0.4",
+    "hash": "sha256-4E3H0n6UloSxvN41xi7hltJb9+hfaFbqwb/eOQOfNsI="
+  },
+  {
+    "pname": "System.Reflection.Metadata",
+    "version": "1.6.0",
+    "hash": "sha256-JJfgaPav7UfEh4yRAQdGhLZF1brr0tUWPl6qmfNWq/E="
+  },
+  {
+    "pname": "System.Text.Encodings.Web",
+    "version": "9.0.4",
+    "hash": "sha256-NOxnuUHtLVT+aTaThLSw8UFgF3ViEL/0ZTliM42LnlQ="
+  },
+  {
+    "pname": "System.Text.Json",
+    "version": "9.0.4",
+    "hash": "sha256-oIOqfOIIUXXVkfFiTCI9wwIJBETQqF7ZcOJv2iYuq1s="
+  }
+]
diff --git a/pkgs/by-name/ge/generate-answer-file/package.nix b/pkgs/by-name/ge/generate-answer-file/package.nix
new file mode 100644
index 000000000000..68dbf7cd0dd2
--- /dev/null
+++ b/pkgs/by-name/ge/generate-answer-file/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildDotnetModule,
+  dotnetCorePackages,
+}:
+buildDotnetModule {
+  pname = "generate-answer-file";
+  version = "2.2";
+
+  src = fetchFromGitHub {
+    owner = "SvenGroot";
+    repo = "GenerateAnswerFile";
+    rev = "v2.2";
+    hash = "sha256-RWC2VOrt5HCLL56bjdF33+KDGpA14QIlVyxWDYA012k=";
+  };
+
+  sourceRoot = "source/src";
+
+  projectFile = [
+    "GenerateAnswerFile/GenerateAnswerFile.csproj"
+    "Ookii.AnswerFile/Ookii.AnswerFile.csproj"
+  ];
+
+  testProjectFile = "Ookii.AnswerFile.Tests/Ookii.AnswerFile.Tests.csproj";
+
+  dotnet-sdk = dotnetCorePackages.combinePackages [
+    dotnetCorePackages.sdk_8_0
+    dotnetCorePackages.sdk_9_0
+  ];
+  dotnet-runtime = dotnetCorePackages.runtime_9_0;
+
+  dotnetBuildFlags = [ "--framework net9.0" ];
+  dotnetInstallFlags = [ "--framework net9.0" ];
+
+  nugetDeps = ./deps.json;
+
+  meta = {
+    description = "CLI tool to generate answer files for Ookii.CommandLine";
+    homepage = "https://github.com/SvenGroot/GenerateAnswerFile";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Cairnstew ];
+    platforms = lib.platforms.all;
+  };
+}
