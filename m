From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] provenant: init at 1.0.18
Date: Fri, 04 Dec 2026 16:46:45 +0000
Message-ID: <597564.patch.740848a8c77d@nixpkgs.nixlore.dev>
In-Reply-To: <597564@nixpkgs.nixlore.dev>
References: <597564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597564/commits/740848a8c77d699f783087b8d61249c487825848
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: Claude Opus 5.5
---
 pkgs/by-name/pr/provenant/package.nix | 78 +++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/pr/provenant/package.nix

diff --git a/pkgs/by-name/pr/provenant/package.nix b/pkgs/by-name/pr/provenant/package.nix
new file mode 100644
index 000000000000..b50bb0b4b1e2
--- /dev/null
+++ b/pkgs/by-name/pr/provenant/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  aws-lc,
+  pkg-config,
+  sqlite,
+  xz,
+  zstd,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+  cacert,
+  gitMinimal,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "provenant";
+  version = "1.0.18";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "getprovenant";
+    repo = "provenant";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-W58vJe39GFmuU98+ipTd8hFoe898mZ/jXm8IuK7t0JQ=";
+  };
+
+  cargoHash = "sha256-RI2MTIEPyo9JTd3bQWGsPyF1hJN4Q9O35/nQqmlZfK0=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    aws-lc
+    sqlite
+    xz
+    zstd
+  ];
+
+  # The test suite takes a long time, so run it in passthru.tests
+  doCheck = false;
+  nativeCheckInputs = [
+    cacert
+    gitMinimal
+    writableTmpDirAsHomeHook
+  ];
+
+  # The tests need log messages enabled
+  preCheck = ''
+    unset RUST_LOG
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru = {
+    tests.cargo = finalAttrs.finalPackage.overrideAttrs (prevAttrs: {
+      doCheck = true;
+      doInstallCheck = false;
+      dontBuild = true;
+      dontFixup = true;
+      cargoCheckType = "debug";
+      installPhase = "touch $out";
+
+      env = prevAttrs.env or { } // {
+        CARGO_PROFILE_DEV_DEBUG = "0";
+      };
+    });
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Fast scanner for licenses, copyrights, package metadata, SBOMs, and provenance data";
+    homepage = "https://getprovenant.dev/";
+    changelog = "https://github.com/getprovenant/provenant/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    mainProgram = "provenant";
+    maintainers = [ lib.maintainers.skyesoss ];
+  };
+})
