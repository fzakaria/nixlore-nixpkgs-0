From: "beeb" <703631+beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swpui: init at 0.2.0
Date: Wed, 29 Apr 2026 18:30:23 +0000
Message-ID: <514814.patch.2da3b379a29e@nixpkgs.nixlore.dev>
In-Reply-To: <514814@nixpkgs.nixlore.dev>
References: <514814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514814/commits/2da3b379a29e556c66947b52f2b0ee3b079e5022
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swpui/package.nix | 32 +++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/sw/swpui/package.nix

diff --git a/pkgs/by-name/sw/swpui/package.nix b/pkgs/by-name/sw/swpui/package.nix
new file mode 100644
index 000000000000..2a3caef736c4
--- /dev/null
+++ b/pkgs/by-name/sw/swpui/package.nix
@@ -0,0 +1,32 @@
+{
+  fetchFromGitHub,
+  lib,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "swpui";
+  version = "0.2.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "beeb";
+    repo = "swpui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9+j2PvV0GKiUutfNgQVEk7kQOB7Eb98K3aKPr3wORRE=";
+  };
+
+  cargoHash = "sha256-IZmZukBt2dlQST0Wsuqgqo+T3hPHIPzbu5OfNxnPSWk=";
+
+  meta = {
+    description = "TUI utility to search and replace with a focus on ergonomics, speed and case-awareness";
+    homepage = "https://github.com/beeb/swpui";
+    changelog = "https://github.com/beeb/swpui/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ beeb ];
+    mainProgram = "swp";
+  };
+})
