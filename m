From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] zellijPlugins.monocle: init at 0.100.2
Date: Wed, 27 May 2026 19:49:45 +0000
Message-ID: <524984.patch.e3b154b891e7@nixpkgs.nixlore.dev>
In-Reply-To: <524984@nixpkgs.nixlore.dev>
References: <524984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524984/commits/e3b154b891e7eef4a01332fae23f043593c8a7e4
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ze/zellij/plugins/rust/monocle.nix        | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/ze/zellij/plugins/rust/monocle.nix

diff --git a/pkgs/by-name/ze/zellij/plugins/rust/monocle.nix b/pkgs/by-name/ze/zellij/plugins/rust/monocle.nix
new file mode 100644
index 000000000000..a8c13044bc35
--- /dev/null
+++ b/pkgs/by-name/ze/zellij/plugins/rust/monocle.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "monocle";
+  version = "0.100.2";
+
+  src = fetchFromGitHub {
+    owner = "imsnif";
+    repo = "monocle";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LZQn4aXroYPpn6pMydo3R4mEcZpUm2m6CDSY4azrJlw=";
+  };
+
+  cargoHash = "sha256-pEskD/J8+zmd6wdGYeJdNlVtnU/2103z5FW3KTXB4Xk=";
+
+  meta = {
+    description = "Fuzzy find file names and contents in style";
+    homepage = "https://github.com/imsnif/monocle";
+    changelog = "https://github.com/imsnif/monocle/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+  };
+})
