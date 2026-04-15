From: "wolfram444" <kamiltox2006@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bleur: init at 0.0.6
Date: Wed, 15 Apr 2026 08:12:34 +0000
Message-ID: <510217.patch.302c6e2e18a7@nixpkgs.nixlore.dev>
In-Reply-To: <510217@nixpkgs.nixlore.dev>
References: <510217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510217/commits/302c6e2e18a7d107bb6f7ea0f2a1f264efdbaede
X-GitHub-Login: wolfram444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: jack rosenberg <56937175+jackrosenberg@users.noreply.github.com>
---
 pkgs/by-name/bl/bleur/package.nix | 41 +++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/bl/bleur/package.nix

diff --git a/pkgs/by-name/bl/bleur/package.nix b/pkgs/by-name/bl/bleur/package.nix
new file mode 100644
index 000000000000..a5d08cfbb974
--- /dev/null
+++ b/pkgs/by-name/bl/bleur/package.nix
@@ -0,0 +1,41 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  pkgs,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "bleur";
+  version = "0.0.6";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "bleur-org";
+    repo = "bleur";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wf8qkKfKl1zCkkwPvIMRI7YI/YrMnukwuGu+W6P82v8=";
+  };
+
+  cargoHash = "sha256-3REb0uFZWF3RBvKXe5Icmp96P9GvrGRuYQyVjexolBU=";
+
+  nativeBuildInputs = [ pkgs.pkg-config ];
+  buildInputs = [ pkgs.openssl ];
+  strictDeps = true;
+
+  meta = {
+    description = "That buddy that will get everything ready for you";
+    platforms = with lib.platforms; linux ++ darwin;
+    mainProgram = "bleur";
+    homepage = "https://bleur.uz/";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [
+      orzklv
+      bahrom04
+      wolfram444
+    ];
+  };
+})
