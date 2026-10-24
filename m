From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rom: init at 0.3.1
Date: Sat, 24 Oct 2026 17:13:45 +0000
Message-ID: <578391.patch.4c188743c599@nixpkgs.nixlore.dev>
In-Reply-To: <578391@nixpkgs.nixlore.dev>
References: <578391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578391/commits/4c188743c599d1d630667a88546c83498ce3b138
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rom/package.nix | 39 +++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ro/rom/package.nix

diff --git a/pkgs/by-name/ro/rom/package.nix b/pkgs/by-name/ro/rom/package.nix
new file mode 100644
index 000000000000..8378fc6655e6
--- /dev/null
+++ b/pkgs/by-name/ro/rom/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rom";
+  version = "0.3.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "manic-systems";
+    repo = "rom";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-c/LlexaefKTbAoz85ehO6h21S/nI3piszZZMIsUNDDk=";
+  };
+
+  cargoHash = "sha256-92cikSkMicuSv8eK7J6J8BEnjnxKNQmKtVCS5OPGyhM=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Flamboyant output monitor for the Nix build tool";
+    homepage = "https://github.com/manic-systems/rom";
+    changelog = "https://github.com/manic-systems/rom/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.eupl12;
+    maintainers = with lib.maintainers; [
+      faukah
+      amaanq
+      NotAShelf
+      qweered
+    ];
+    mainProgram = "rom";
+  };
+})
