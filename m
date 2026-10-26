From: "TheSast" <27977196+TheSast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uclanr: init at 2.1.0
Date: Mon, 26 Oct 2026 09:30:14 +0000
Message-ID: <579154.patch.ae363b1108cf@nixpkgs.nixlore.dev>
In-Reply-To: <579154@nixpkgs.nixlore.dev>
References: <579154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579154/commits/ae363b1108cfae896d077052351f1025516a4cdd
X-GitHub-Login: TheSast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uc/uclanr/package.nix | 32 ++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/uc/uclanr/package.nix

diff --git a/pkgs/by-name/uc/uclanr/package.nix b/pkgs/by-name/uc/uclanr/package.nix
new file mode 100644
index 000000000000..e6a4ffe9c583
--- /dev/null
+++ b/pkgs/by-name/uc/uclanr/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "uclanr";
+  version = "2.1.0";
+
+  src = fetchFromGitHub {
+    owner = "axlefublr";
+    repo = "uclanr";
+    tag = finalAttrs.version;
+    hash = "sha256-hnExkzsrdr+e7Y15IlP6JcC9dXN9We3r64IhFHWz8/U=";
+  };
+
+  cargoHash = "sha256-jOBIJAdkKxYy3NqQgbRAPN3OKPXJtQWs/W73g13CBQ8=";
+
+  meta = {
+    description = "A random word picker that gives you actually useful words";
+    homepage = "https://github.com/Axlefublr/uclanr";
+    changelog = "https://github.com/Axlefublr/uclanr/releases/tag/${finalAttrs.version}";
+    license = with lib.licenses; [
+      mit
+    ];
+    maintainers = with lib.maintainers; [
+      TheSast
+    ];
+    mainProgram = "uclanr";
+    platforms = lib.platforms.all;
+  };
+})
