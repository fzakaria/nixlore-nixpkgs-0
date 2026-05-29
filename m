From: "gusahlg" <gusahlg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gharial: init at 0.2.1
Date: Fri, 29 May 2026 18:56:55 +0000
Message-ID: <525676.patch.03b7aacfcee1@nixpkgs.nixlore.dev>
In-Reply-To: <525676@nixpkgs.nixlore.dev>
References: <525676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525676/commits/03b7aacfcee1cd798494d0b6e3ff56fd172a0831
X-GitHub-Login: gusahlg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nico Felbinger <26925347+felbinger@users.noreply.github.com>
---
 pkgs/by-name/gh/gharial/package.nix | 42 +++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/gh/gharial/package.nix

diff --git a/pkgs/by-name/gh/gharial/package.nix b/pkgs/by-name/gh/gharial/package.nix
new file mode 100644
index 000000000000..d63ac39621c6
--- /dev/null
+++ b/pkgs/by-name/gh/gharial/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  wayland,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "gharial";
+  version = "0.2.1";
+  __structuredAttrs = true;
+  src = fetchFromGitHub {
+    owner = "gusahlg";
+    repo = "gharial";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-o5r8nK95FE5lBMLZfqziEE7JGOAO0HQfxFcybMWee9s=";
+  };
+
+  cargoHash = "sha256-Fqhgdqs7xXmd6Bpg7kYLWLiu+Yn4JTbMtJo4iLLFcIs=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    wayland
+  ];
+
+  meta = {
+    description = "Minimal external window manager for the river Wayland compositor";
+    homepage = "https://github.com/gusahlg/gharial";
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
+    maintainers = with lib.maintainers; [ gusahlg ];
+    mainProgram = "gharial";
+    platforms = lib.platforms.linux;
+  };
+})
