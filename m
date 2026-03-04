From: "Jan Philipp Tebernum" <jan.tebernum@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/89] rust-rpxy: init at 0.10.4
Date: Wed, 04 Mar 2026 22:28:34 +0000
Message-ID: <496714.patch.dc0f0a898d70@nixpkgs.nixlore.dev>
In-Reply-To: <496714@nixpkgs.nixlore.dev>
References: <496714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496714/commits/dc0f0a898d703941b974148df7fc48de59a3f87c
X-GitHub-Login: maxcabrajac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rust-rpxy/package.nix | 33 +++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ru/rust-rpxy/package.nix

diff --git a/pkgs/by-name/ru/rust-rpxy/package.nix b/pkgs/by-name/ru/rust-rpxy/package.nix
new file mode 100644
index 000000000000..af160c550f52
--- /dev/null
+++ b/pkgs/by-name/ru/rust-rpxy/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rust-rpxy";
+  version = "0.10.4";
+
+  src = fetchFromGitHub {
+    owner = "junkurihara";
+    repo = "rust-rpxy";
+    tag = finalAttrs.version;
+    hash = "sha256-KGg+OtQj1PIp/zbViPTyAUvm6bRzWB1l6ktpDEOIDYM=";
+    fetchSubmodules = true;
+  };
+
+  cargoHash = "sha256-Fe/64ytHYBf1/VvWVGWrXiqHwAcoUh76zgHJ8FbTbzE=";
+
+  meta = {
+    description = "Http reverse proxy serving multiple domain names and terminating TLS for http/1.1, 2 and 3, written in Rust";
+    homepage = "https://github.com/junkurihara/rust-rpxy";
+    changelog = "https://github.com/junkurihara/rust-rpxy/releases/tag/${finalAttrs.version}";
+    license = with lib.licenses; [
+      mit
+    ];
+    maintainers = with lib.maintainers; [
+      jpteb
+    ];
+    mainProgram = "rpxy";
+    platforms = lib.platforms.all;
+  };
+})
