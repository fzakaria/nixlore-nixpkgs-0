From: =?utf-8?q?Lo=C3=AFc_Reynier?= <loic@loicreynier.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fortitude: init at 0.7.5-unstable-2025-10-14
Date: Tue, 14 Oct 2025 18:38:47 +0000
Message-ID: <452024.patch.8f504d1eaea9@nixpkgs.nixlore.dev>
In-Reply-To: <452024@nixpkgs.nixlore.dev>
References: <452024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452024/commits/8f504d1eaea986d9db2197b2e2dbbb4c50b9883c
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fortitude/package.nix | 30 +++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/fo/fortitude/package.nix

diff --git a/pkgs/by-name/fo/fortitude/package.nix b/pkgs/by-name/fo/fortitude/package.nix
new file mode 100644
index 000000000000..216151c00df0
--- /dev/null
+++ b/pkgs/by-name/fo/fortitude/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "fortitude";
+  version = "0.7.5-unstable-2025-10-14";
+
+  src = fetchFromGitHub {
+    owner = "PlasmaFAIR";
+    repo = "fortitude";
+    rev = "ca65546d69947500eeb37a2bbc58151012ab40d9";
+    hash = "sha256-PKOPQnVQbvqEoCPO9K3ofajbcId83uLbma6R9RiBzys=";
+  };
+
+  cargoHash = "sha256-hNAONXSy1uxm7AHvMHWNboL9NpQfvEOfTQivushp7S4=";
+
+  meta = {
+    description = "Fortran linter written in Rust inspired by Ruff";
+    homepage = "https://fortitude.readthedocs.io/en/stable/";
+    downloadPage = "https://github.com/PlasmaFAIR/fortitude";
+    changelog = "https://github.com/PlasmaFAIR/fortitude/blob/main/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "fortitude";
+    maintainers = with lib.maintainers; [ loicreynier ];
+    platforms = with lib.platforms; windows ++ darwin ++ linux;
+  };
+}
