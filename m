From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] zellijPlugins.switch: init at 0.2.1
Date: Wed, 27 May 2026 19:49:49 +0000
Message-ID: <524984.patch.aaa6546ad491@nixpkgs.nixlore.dev>
In-Reply-To: <524984@nixpkgs.nixlore.dev>
References: <524984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524984/commits/aaa6546ad491c273d21a992a753578cf8d97ee1a
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ze/zellij/plugins/rust/switch.nix | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/by-name/ze/zellij/plugins/rust/switch.nix

diff --git a/pkgs/by-name/ze/zellij/plugins/rust/switch.nix b/pkgs/by-name/ze/zellij/plugins/rust/switch.nix
new file mode 100644
index 000000000000..d30a62dfd9e6
--- /dev/null
+++ b/pkgs/by-name/ze/zellij/plugins/rust/switch.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "zellij-switch";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "mostafaqanbaryan";
+    repo = "zellij-switch";
+    tag = finalAttrs.version;
+    hash = "sha256-IPg0pBw0ciF+xl6viq3nK+dvZoDZrfBDui7dkPLz258=";
+  };
+
+  cargoHash = "sha256-Fv8PRfVzIOTHHChXBy9rkrnu7/bD07a+sQJlLw9Qwgc=";
+
+  meta = {
+    description = "Switch between sessions in CLI using `zellij pipe`";
+    homepage = "https://github.com/mostafaqanbaryan/zellij-switch";
+    license = lib.licenses.unfree; # https://github.com/mostafaqanbaryan/zellij-switch/pull/14
+  };
+})
