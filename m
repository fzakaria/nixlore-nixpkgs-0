From: "gwg313" <gwg313@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] threatdeck: init at 0.1.3
Date: Sun, 03 May 2026 22:22:18 +0000
Message-ID: <516259.patch.33f26563fe34@nixpkgs.nixlore.dev>
In-Reply-To: <516259@nixpkgs.nixlore.dev>
References: <516259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516259/commits/33f26563fe344a26ea723b125fc2df6b9a91e8fa
X-GitHub-Login: gwg313
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: gwg313 <gwg313@pm.me>
---
 pkgs/by-name/th/threatdeck/package.nix | 38 ++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/th/threatdeck/package.nix

diff --git a/pkgs/by-name/th/threatdeck/package.nix b/pkgs/by-name/th/threatdeck/package.nix
new file mode 100644
index 000000000000..f0caacbc4ea6
--- /dev/null
+++ b/pkgs/by-name/th/threatdeck/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  sqlite,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "threatdeck";
+  version = "0.1.3";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "gripebomb";
+    repo = "threatdeck";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WJ4Mk3E8BAn/tRU5FJdlQxOTgRX+dSBvtBZSQ14NVJc=";
+  };
+
+  cargoHash = "sha256-C5EwT+0cXh75sGhPiwU5EdmBWq8XneGUJIGGRxRJkIs=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    sqlite
+  ];
+
+  meta = {
+    description = "Terminal-based threat intelligence monitoring and alerting platform";
+    homepage = "https://github.com/gripebomb/threatdeck";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gwg313 ];
+    mainProgram = "ThreatDeck";
+  };
+})
