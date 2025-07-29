From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ttypr: init at 0.3.6
Date: Tue, 29 Jul 2025 23:53:01 +0000
Message-ID: <429490.patch.b82c71232702@nixpkgs.nixlore.dev>
In-Reply-To: <429490@nixpkgs.nixlore.dev>
References: <429490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429490/commits/b82c712327022c12f27034370e08fd25a5b99883
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/ttypr/package.nix | 35 +++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/tt/ttypr/package.nix

diff --git a/pkgs/by-name/tt/ttypr/package.nix b/pkgs/by-name/tt/ttypr/package.nix
new file mode 100644
index 000000000000..6a9c0c002d8f
--- /dev/null
+++ b/pkgs/by-name/tt/ttypr/package.nix
@@ -0,0 +1,35 @@
+{
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ttypr";
+  version = "0.3.6";
+
+  src = fetchFromGitHub {
+    owner = "tanciaku";
+    repo = "ttypr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-y6FXkNfd+4Nkus+Z6Ah2AJX9iWeXQnIDeKmuLFUZDdQ=";
+  };
+
+  cargoHash = "sha256-bmwvirAbjzD5NJDHJgbPhnNqTdfo8CWJ2JWgFEBz+2Y=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/tanciaku/ttypr/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    description = "Terminal typing practice";
+    longDescription = ''
+      ttypr is a simple, lightweight typing practice application that
+      runs in your terminal, built with Rust and Ratatui.
+    '';
+    homepage = "https://github.com/hotellogical05/ttypr";
+    license = lib.licenses.mit;
+    mainProgram = "ttypr";
+    maintainers = with lib.maintainers; [ yiyu ];
+  };
+})
