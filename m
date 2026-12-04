From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hhc: init at 0.5.0
Date: Fri, 04 Dec 2026 23:24:47 +0000
Message-ID: <597715.patch.1864bc972c4a@nixpkgs.nixlore.dev>
In-Reply-To: <597715@nixpkgs.nixlore.dev>
References: <597715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597715/commits/1864bc972c4a73261a6bd6c05a2d251ded3b75e7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool to inspect and analyze HTTP response headers

https://github.com/inradii/hhc
---
 pkgs/by-name/hh/hhc/package.nix | 44 +++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/hh/hhc/package.nix

diff --git a/pkgs/by-name/hh/hhc/package.nix b/pkgs/by-name/hh/hhc/package.nix
new file mode 100644
index 000000000000..091ab37d9b79
--- /dev/null
+++ b/pkgs/by-name/hh/hhc/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  aws-lc,
+  fetchFromGitHub,
+  nix-update-script,
+  pkg-config,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "hhc";
+  version = "0.5.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "inradii";
+    repo = "hhc";
+    tag = finalAttrs.version;
+    hash = "sha256-ted56hXBCB8H5Plp3yr1/k/PnPYdv7lwor5M+QcTnpo=";
+  };
+
+  cargoHash = "sha256-aOk0n2VqiQObF7VOgBhA56lXpIa/tUaHWTYmXXO4xto=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ aws-lc ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool to inspect and analyze HTTP response headers";
+    homepage = "https://github.com/inradii/hhc";
+    changelog = "https://github.com/inradii/hhc/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "hhc";
+  };
+})
