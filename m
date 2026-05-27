From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] zellijPlugins.harpoon: init at 0.3.0
Date: Wed, 27 May 2026 19:49:44 +0000
Message-ID: <524984.patch.80c41a16a6e0@nixpkgs.nixlore.dev>
In-Reply-To: <524984@nixpkgs.nixlore.dev>
References: <524984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524984/commits/80c41a16a6e0927085222bdb370d6105b0a62a65
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ze/zellij/plugins/rust/harpoon.nix        | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/ze/zellij/plugins/rust/harpoon.nix

diff --git a/pkgs/by-name/ze/zellij/plugins/rust/harpoon.nix b/pkgs/by-name/ze/zellij/plugins/rust/harpoon.nix
new file mode 100644
index 000000000000..5592a95368c0
--- /dev/null
+++ b/pkgs/by-name/ze/zellij/plugins/rust/harpoon.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "harpoon";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "Nacho114";
+    repo = "harpoon";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JmYcbzxIF6qZs2/RKuspHqNpyDibGp9CVQJj47y/BOQ=";
+  };
+
+  cargoHash = "sha256-lsv5Wssakni18jif++fPo3Z5WyBtvPsGpWwG3abR7jQ=";
+
+  meta = {
+    description = "Quickly navigate your panes (clone of nvim's harpoon)";
+    homepage = "https://github.com/Nacho114/harpoon";
+    changelog = "https://github.com/Nacho114/harpoon/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+  };
+})
