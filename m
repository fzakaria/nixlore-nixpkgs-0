From: "Jamal Habash" <git@jamal.haba.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ziti: init at 2.0.2
Date: Sun, 19 Oct 2025 10:59:16 +0000
Message-ID: <453502.patch.3614333a2120@nixpkgs.nixlore.dev>
In-Reply-To: <453502@nixpkgs.nixlore.dev>
References: <453502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453502/commits/3614333a21206d96fdc79ba8c344ac9b9d286ae9
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see: https://github.com/openziti/ziti/releases/tag/v2.0.2

Co-authored-by: Andrew Zah <zah@andrewzah.com>
---
 pkgs/by-name/zi/ziti/package.nix | 53 ++++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/zi/ziti/package.nix

diff --git a/pkgs/by-name/zi/ziti/package.nix b/pkgs/by-name/zi/ziti/package.nix
new file mode 100644
index 000000000000..cbc9c5596218
--- /dev/null
+++ b/pkgs/by-name/zi/ziti/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "ziti";
+  version = "2.0.2";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "openziti";
+    repo = "ziti";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Aq/DpL9yYzdG270MzASbXJPzQ7AYEv91qGKAhEqOJk8=";
+  };
+
+  vendorHash = "sha256-oL53p692Txkc2xS2iARcjZRMig2GGtcsLrMt5msW/qw=";
+
+  subPackages = [
+    "ziti"
+    "controller"
+    "router"
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/openziti/ziti/v2/common/version.Version=${finalAttrs.version}"
+    "-X github.com/openziti/ziti/v2/common/version.Revision=v${finalAttrs.src.rev}"
+    "-X github.com/openziti/ziti/v2/common/version.BuildDate=1970-01-01T00:00:00Z"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  meta = {
+    description = "CLI for working with a Ziti deployment";
+    changelog = "https://github.com/openziti/ziti/releases/tag/v${finalAttrs.version}";
+    homepage = "https://openziti.io/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      jamalhabash
+      andrewzah
+    ];
+    mainProgram = "ziti";
+  };
+})
