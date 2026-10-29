From: "kpbaks" <kristoffer.pbs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hashcards: init at 0.5.0
Date: Thu, 29 Oct 2026 14:03:28 +0000
Message-ID: <580516.patch.10d5b80c2ea8@nixpkgs.nixlore.dev>
In-Reply-To: <580516@nixpkgs.nixlore.dev>
References: <580516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580516/commits/10d5b80c2ea8e624c2a2390fa8681ae97f27cbf6
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/eudoxia0/hashcards

Assisted-by: nix-init
---
 pkgs/by-name/ha/hashcards/package.nix | 58 +++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/ha/hashcards/package.nix

diff --git a/pkgs/by-name/ha/hashcards/package.nix b/pkgs/by-name/ha/hashcards/package.nix
new file mode 100644
index 000000000000..333524e814eb
--- /dev/null
+++ b/pkgs/by-name/ha/hashcards/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  sqlite,
+  cacert,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "hashcards";
+  version = "0.5.0";
+  __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
+
+  src = fetchFromGitHub {
+    owner = "eudoxia0";
+    repo = "hashcards";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XX3j5ljOpyIxFJq3NPAM7ZPGoc33BH0bGOFMzJJ7XEg=";
+  };
+
+  cargoHash = "sha256-CK4k8etB4MZUkJWk/OabuBuIN+AkT/GulsYS1Qa7NVE=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+    sqlite
+  ];
+
+  env = {
+    LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
+  };
+
+  preCheck = ''
+    export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Plain text-based spaced repetition system";
+    homepage = "https://github.com/eudoxia0/hashcards";
+    changelog = "https://github.com/eudoxia0/hashcards/blob/${finalAttrs.src.rev}/CHANGELOG.xsd";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "hashcards";
+  };
+})
