From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forgelink: init at 0.3.12
Date: Tue, 23 Jun 2026 16:33:39 +0000
Message-ID: <534643.patch.9267c8ec1cab@nixpkgs.nixlore.dev>
In-Reply-To: <534643@nixpkgs.nixlore.dev>
References: <534643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534643/commits/9267c8ec1cab44b10f178e5e7bbd64ec923c5d6d
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dpassen/forgelink

Assisted-by: nix-init
---
 pkgs/by-name/fo/forgelink/package.nix | 38 +++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/fo/forgelink/package.nix

diff --git a/pkgs/by-name/fo/forgelink/package.nix b/pkgs/by-name/fo/forgelink/package.nix
new file mode 100644
index 000000000000..277c37529536
--- /dev/null
+++ b/pkgs/by-name/fo/forgelink/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "forgelink";
+  version = "0.3.12";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "dpassen";
+    repo = "forgelink";
+    rev = "3470588d92d3b4d175d9fc8cf5f9a5106ee885ca";
+    hash = "sha256-PFH7ie0TmXXhZm4zfgXZ43PHUqpJsbDSVOk/HBNyt4k=";
+  };
+
+  cargoHash = "sha256-mU7fBheJNojA2Tcs7cA/lc7FwkYg6J9RChs7hYl3p0I=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI for generating shareable URLs to files in hosted git repositories";
+    homepage = "https://github.com/dpassen/forgelink";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "forgelink";
+  };
+})
