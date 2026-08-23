From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corrode-scanner: init at 0.5.1
Date: Sun, 23 Aug 2026 16:28:57 +0000
Message-ID: <555791.patch.7600c0a6578b@nixpkgs.nixlore.dev>
In-Reply-To: <555791@nixpkgs.nixlore.dev>
References: <555791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555791/commits/7600c0a6578b34b2384b8b2a4263df368dbf7ad9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Security scanner for finding exposed credentials, secrets,
and vulnerabilities

https://github.com/ul0gic/corrode
---
 pkgs/by-name/co/corrode-scanner/package.nix | 41 +++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/co/corrode-scanner/package.nix

diff --git a/pkgs/by-name/co/corrode-scanner/package.nix b/pkgs/by-name/co/corrode-scanner/package.nix
new file mode 100644
index 000000000000..484b944fef1a
--- /dev/null
+++ b/pkgs/by-name/co/corrode-scanner/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "corrode-scanner";
+  version = "0.5.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ul0gic";
+    repo = "corrode";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cxmX0UOEI78P9K4glTh7B2b+/Uc5pHY961RamarvZm0=";
+  };
+
+  cargoHash = "sha256-f+gwucHpQu5IJqll/DmGYkNwu/5a2esl9URpwj7c3Pc=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Security scanner for finding exposed credentials, secrets, and vulnerabilities";
+    homepage = "https://github.com/ul0gic/corrode";
+    changelog = "https://github.com/ul0gic/corrode/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "corrode-scanner";
+  };
+})
