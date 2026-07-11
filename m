From: "Evelyn Chance" <6444703+drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pomni: init at 1.1.1
Date: Sat, 11 Jul 2026 21:31:24 +0000
Message-ID: <540862.patch.1f615e2638ff@nixpkgs.nixlore.dev>
In-Reply-To: <540862@nixpkgs.nixlore.dev>
References: <540862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540862/commits/1f615e2638ffdb42bd3a3f24adecee99ea8f45fd
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pomni/deps.json   | 47 +++++++++++++++++++++++++++++++
 pkgs/by-name/po/pomni/package.nix | 47 +++++++++++++++++++++++++++++++
 2 files changed, 94 insertions(+)
 create mode 100644 pkgs/by-name/po/pomni/deps.json
 create mode 100644 pkgs/by-name/po/pomni/package.nix

diff --git a/pkgs/by-name/po/pomni/deps.json b/pkgs/by-name/po/pomni/deps.json
new file mode 100644
index 000000000000..e7ccdd46b901
--- /dev/null
+++ b/pkgs/by-name/po/pomni/deps.json
@@ -0,0 +1,47 @@
+[
+  {
+    "pname": "CSharpier",
+    "version": "1.3.0",
+    "hash": "sha256-hwieEoQTcATyKZIZ7CQSWANPBv+pEShg6cDXU5EIexU="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
+    "version": "8.0.0",
+    "hash": "sha256-75KzEGWjbRELczJpCiJub+ltNUMMbz5A/1KQU+5dgP8="
+  },
+  {
+    "pname": "Microsoft.IO.RecyclableMemoryStream",
+    "version": "3.0.1",
+    "hash": "sha256-unFg/5EcU/XKJbob4GtQC43Ydgi5VjeBGs7hfhj4EYo="
+  },
+  {
+    "pname": "Microsoft.Kiota.Abstractions",
+    "version": "2.0.0",
+    "hash": "sha256-vTpcCiHDNaDE7slU7C0ebP7g9TD7hS5/Mushl/by9Sc="
+  },
+  {
+    "pname": "Microsoft.Kiota.Http.HttpClientLibrary",
+    "version": "2.0.0",
+    "hash": "sha256-sYQHaCZlES6FvGkWYAhwhPocFRQevrLW/8ZAjN8YyE8="
+  },
+  {
+    "pname": "Microsoft.Kiota.Serialization.Json",
+    "version": "2.0.0",
+    "hash": "sha256-1bzWjJui+N2RY5sKQGX4fQ2kJ7AfHjIf76cX2kXCFD0="
+  },
+  {
+    "pname": "Microsoft.OpenApi.Kiota",
+    "version": "1.34.1",
+    "hash": "sha256-SqFPEtVz1WROsWe4N8T6ENfXt+xKZjS4vEAmJp+adnE="
+  },
+  {
+    "pname": "Std.UriTemplate",
+    "version": "2.0.8",
+    "hash": "sha256-0f3ydgUE2KDzzHmN4FREzXLDrPJgLZemx917muHX90k="
+  },
+  {
+    "pname": "System.CommandLine",
+    "version": "2.0.10",
+    "hash": "sha256-iljDXiGjtA+w9kLHLtyRSm67VvRnTKiQSfPUTNt2BUE="
+  }
+]
diff --git a/pkgs/by-name/po/pomni/package.nix b/pkgs/by-name/po/pomni/package.nix
new file mode 100644
index 000000000000..38fbbd5fbd3c
--- /dev/null
+++ b/pkgs/by-name/po/pomni/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildDotnetModule,
+  dotnetCorePackages,
+  fetchFromGitHub,
+  stdenv,
+  darwin,
+  nix-update-script,
+}:
+
+buildDotnetModule (finalAttrs: {
+  pname = "pomni";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "drakon64";
+    repo = "Pomni";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+AnPJKV+eLoSjlIZK+6oJLN2kEYpxeFROI/IXmhuSE8=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  projectFile = "src/Pomni.csproj";
+  nugetDeps = ./deps.json;
+
+  # Required for Native AOT
+  nativeBuildInputs = [ stdenv.cc ];
+  buildInputs = lib.optional stdenv.hostPlatform.isDarwin darwin.ICU;
+  selfContainedBuild = true;
+
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  dotnet-runtime = null; # No runtime required for Native AOT
+
+  executables = [ "pomni" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Nix dependency locking and updating";
+    homepage = "https://github.com/drakon64/Pomni";
+    license = lib.licenses.eupl12;
+    mainProgram = "pomni";
+    maintainers = with lib.maintainers; [ drakon64 ];
+  };
+})
