From: "Franta Bartik" <fb@franta.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rura: init at 1.3.0
Date: Tue, 14 Jul 2026 17:16:21 +0000
Message-ID: <541883.patch.4fbb919a47d1@nixpkgs.nixlore.dev>
In-Reply-To: <541883@nixpkgs.nixlore.dev>
References: <541883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541883/commits/4fbb919a47d1e18ff9aba9ada62c4535ef3ddc5d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to 1.2.0

Upgrade to 1.3.0

(cherry picked from commit 0480c371b2a545ab55b92ac337471a14d721ec50)
---
 pkgs/by-name/ru/rura/package.nix | 38 ++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ru/rura/package.nix

diff --git a/pkgs/by-name/ru/rura/package.nix b/pkgs/by-name/ru/rura/package.nix
new file mode 100644
index 000000000000..793aef7442a1
--- /dev/null
+++ b/pkgs/by-name/ru/rura/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  testers,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rura";
+  version = "1.3.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tlipinski";
+    repo = "rura";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cwL3Dw1qPYcKFzy0CV/XI7jZWHZZoZumdbB2kK+9jdc=";
+  };
+
+  cargoHash = "sha256-T/7v1WxTfsilw5i592EoRWxpkaL4bnluXmCModO1WQg=";
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
+  meta = {
+    description = "Interactive TUI scratchpad for building shell pipelines";
+    homepage = "https://github.com/tlipinski/rura";
+    changelog = "https://github.com/tlipinski/rura/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ frantathefranta ];
+    mainProgram = "rura";
+  };
+})
