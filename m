From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] zellijPlugins.forgot: init at 0.4.2
Date: Wed, 27 May 2026 19:49:42 +0000
Message-ID: <524984.patch.e847af1039e3@nixpkgs.nixlore.dev>
In-Reply-To: <524984@nixpkgs.nixlore.dev>
References: <524984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524984/commits/e847af1039e3278dd0ba27e4f9500ef443bba9bd
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ze/zellij/plugins/rust/forgot.nix | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/ze/zellij/plugins/rust/forgot.nix

diff --git a/pkgs/by-name/ze/zellij/plugins/rust/forgot.nix b/pkgs/by-name/ze/zellij/plugins/rust/forgot.nix
new file mode 100644
index 000000000000..fffab276af70
--- /dev/null
+++ b/pkgs/by-name/ze/zellij/plugins/rust/forgot.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "zellij-forgot";
+  version = "0.4.2";
+
+  src = fetchFromGitHub {
+    owner = "karimould";
+    repo = "zellij-forgot";
+    tag = finalAttrs.version;
+    hash = "sha256-QS09lC6yyUZA13PHERrdY/phfo1QoHAmRPpQUGL3pP8=";
+  };
+
+  cargoHash = "sha256-GR3bg6Rf6opb0jh8Hyv1y7gpsBh8nRExPjcGzIafHXg=";
+
+  meta = {
+    description = "Remember your keybinds and all the other things";
+    homepage = "https://github.com/karimould/zellij-forgot";
+    changelog = "https://github.com/karimould/zellij-forgot/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+  };
+})
