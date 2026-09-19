From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asphyxia: init at 0.10.0
Date: Sat, 19 Sep 2026 07:57:50 +0000
Message-ID: <564816.patch.f8e69c3114c6@nixpkgs.nixlore.dev>
In-Reply-To: <564816@nixpkgs.nixlore.dev>
References: <564816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564816/commits/f8e69c3114c6944135c32b0c9e19d05de8cb85cd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Parallel network scanner

https://github.com/jtprogru/asphyxia
---
 pkgs/by-name/as/asphyxia/package.nix | 45 ++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/as/asphyxia/package.nix

diff --git a/pkgs/by-name/as/asphyxia/package.nix b/pkgs/by-name/as/asphyxia/package.nix
new file mode 100644
index 000000000000..65615fbd3e1c
--- /dev/null
+++ b/pkgs/by-name/as/asphyxia/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchFromGitHub,
+  libpcap,
+  nix-update-script,
+  pkg-config,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "asphyxia";
+  version = "0.10.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jtprogru";
+    repo = "asphyxia";
+    tag = finalAttrs.version;
+    hash = "sha256-XjpGhdHYzTCFtQ2W9KD8VY7RSvQPPgbxJD80GIAaKFM=";
+  };
+
+  cargoHash = "sha256-lOH8mrZiauXoI7jYFHQ/klo9enS0aOixk5b6InUED2o=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ libpcap ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Parallel network scanner";
+    homepage = "https://github.com/jtprogru/asphyxia";
+    changelog = "https://github.com/jtprogru/asphyxia/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "asphyxia";
+  };
+})
