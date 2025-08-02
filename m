From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eon: init at 0.2.0
Date: Sat, 02 Aug 2025 02:47:18 +0000
Message-ID: <430272.patch.5a7caa466510@nixpkgs.nixlore.dev>
In-Reply-To: <430272@nixpkgs.nixlore.dev>
References: <430272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430272/commits/5a7caa4665100c4378876388f71620fd09f39e46
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eo/eon/package.nix | 41 +++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/eo/eon/package.nix

diff --git a/pkgs/by-name/eo/eon/package.nix b/pkgs/by-name/eo/eon/package.nix
new file mode 100644
index 000000000000..cdaee2948990
--- /dev/null
+++ b/pkgs/by-name/eo/eon/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "eon";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "emilk";
+    repo = "eon";
+    tag = finalAttrs.version;
+    hash = "sha256-dsm4r3Or1QDA32VqERnak01vHcf7E8d/+F/S+lmMedA=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-oaYykh2NtGPlDq5JSuCMaKmD65b1xZbeuGUDZD/STD0=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Simple and friendly config format";
+    longDescription = ''
+      The simple and friendly config format aimed to be a replacement
+      for Toml and Yaml.
+    '';
+    homepage = "https://github.com/emilk/eon";
+    changelog = "https://github.com/emilk/eon/blob/${finalAttrs.version}/RELEASES.md";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "eonfmt";
+  };
+})
