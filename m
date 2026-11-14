From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] impacket-rs: init at 0.2.1
Date: Sat, 14 Nov 2026 15:23:46 +0000
Message-ID: <588232.patch.f4ce90aee1cf@nixpkgs.nixlore.dev>
In-Reply-To: <588232@nixpkgs.nixlore.dev>
References: <588232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588232/commits/f4ce90aee1cfeaf3bf60338ff5b4238640daf03b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Impacket protocols and Active Directory tools

https://github.com/nestho/impacket-rs
---
 pkgs/by-name/im/impacket-rs/package.nix | 33 +++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/im/impacket-rs/package.nix

diff --git a/pkgs/by-name/im/impacket-rs/package.nix b/pkgs/by-name/im/impacket-rs/package.nix
new file mode 100644
index 000000000000..f807b9edd325
--- /dev/null
+++ b/pkgs/by-name/im/impacket-rs/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "impacket-rs";
+  version = "0.2.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "nestho";
+    repo = "impacket-rs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-eStw3Pg+Y+q7FfWLC1EEW/tC3B436Ejf9AgR6OQvJhY=";
+  };
+
+  cargoHash = "sha256-TCD5LmVPAotGrAzaRjOHXZnL9CVYIkq1xPy7bOsEaCY=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Impacket protocols and Active Directory tools";
+    homepage = "https://github.com/nestho/impacket-rs";
+    changelog = "https://github.com/nestho/impacket-rs/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "impacket-rs";
+  };
+})
