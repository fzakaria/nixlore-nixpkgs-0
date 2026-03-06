From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pqcscan: init at 0.8.0
Date: Fri, 06 Mar 2026 12:02:10 +0000
Message-ID: <497195.patch.f27451f92ee0@nixpkgs.nixlore.dev>
In-Reply-To: <497195@nixpkgs.nixlore.dev>
References: <497195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497195/commits/f27451f92ee0085bd7fb352ec54f47cb6b8d0df4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Post-Quantum Cryptography Scanner

https://github.com/anvilsecure/pqcscan
---
 pkgs/by-name/pq/pqcscan/package.nix | 33 +++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/pq/pqcscan/package.nix

diff --git a/pkgs/by-name/pq/pqcscan/package.nix b/pkgs/by-name/pq/pqcscan/package.nix
new file mode 100644
index 000000000000..ed8c754c378b
--- /dev/null
+++ b/pkgs/by-name/pq/pqcscan/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "pqcscan";
+  version = "0.8.0";
+
+  src = fetchFromGitHub {
+    owner = "anvilsecure";
+    repo = "pqcscan";
+    tag = finalAttrs.version;
+    hash = "sha256-+IwUESqmxvZu53n5ORNoYVD8JiSwAjD9AudnsXfIKvc=";
+  };
+
+  cargoHash = "sha256-ZZm1I4fsw4PDCVZYuyhy4fC5ocfz1Snrv9vMltF26x8=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  meta = {
+    description = "Post-Quantum Cryptography Scanner";
+    homepage = "https://github.com/anvilsecure/pqcscan";
+    changelog = "https://github.com/anvilsecure/pqcscan/releases/tag/${finalAttrs.src.rev}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "pqcscan";
+  };
+})
