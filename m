From: =?utf-8?q?Kristoffer_Plagborg_Bak_S=C3=B8rensen?= <kristoffer.plagborgbak.soerensen@beumer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deff: init at 0.2.4
Date: Mon, 09 Mar 2026 11:09:49 +0000
Message-ID: <498191.patch.d9e0e0290ebc@nixpkgs.nixlore.dev>
In-Reply-To: <498191@nixpkgs.nixlore.dev>
References: <498191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498191/commits/d9e0e0290ebca4604b03b022f8a4e197af36dfeb
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deff/package.nix | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/de/deff/package.nix

diff --git a/pkgs/by-name/de/deff/package.nix b/pkgs/by-name/de/deff/package.nix
new file mode 100644
index 000000000000..cffa10481393
--- /dev/null
+++ b/pkgs/by-name/de/deff/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "deff";
+  version = "0.2.4";
+
+  src = fetchFromGitHub {
+    owner = "flamestro";
+    repo = "deff";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CZl9KDeBVo8qgYZNgQST8ThBwA7C6WjG3Dn1IE2nw7g=";
+  };
+
+  cargoHash = "sha256-rjt4513Cs3tDM3XJ+Qx4E2ECCowGBq6zAqaxRtvGNVg=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Interactive, side-by-side file review for git diffs with per-file navigation, vertical and horizontal scrolling, syntax highlighting, and added/deleted line tinting";
+    homepage = "https://github.com/flamestro/deff";
+    changelog = "https://github.com/flamestro/deff/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "deff";
+  };
+})
