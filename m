From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cssmodules-language-server: init at 1.5.2
Date: Sat, 22 Nov 2025 14:32:28 +0000
Message-ID: <464012.patch.1d4016174364@nixpkgs.nixlore.dev>
In-Reply-To: <464012@nixpkgs.nixlore.dev>
References: <464012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464012/commits/1d4016174364ce83ddb472df28aac0c096e19010
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cs/cssmodules-language-server/package.nix | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/cs/cssmodules-language-server/package.nix

diff --git a/pkgs/by-name/cs/cssmodules-language-server/package.nix b/pkgs/by-name/cs/cssmodules-language-server/package.nix
new file mode 100644
index 000000000000..5559bf3f12ae
--- /dev/null
+++ b/pkgs/by-name/cs/cssmodules-language-server/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "cssmodules-language-server";
+  version = "1.5.2";
+
+  src = fetchFromGitHub {
+    owner = "antonk52";
+    repo = "cssmodules-language-server";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9RZNXdmBP4OK7k/0LuuvqxYGG2fESYTCFNCkAWZQapk=";
+  };
+
+  npmDepsHash = "sha256-1CnCgut0Knf97+YHVJGUZqnRId/BwHw+jH1YPIrDPCA=";
+
+  meta = {
+    description = "Language server for autocompletion and go-to-definition functionality for css modules";
+    changelog = "https://github.com/antonk52/cssmodules-language-server/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/antonk52/cssmodules-language-server";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nicknb ];
+    mainProgram = "cssmodules-language-server";
+    platforms = lib.platforms.unix;
+  };
+})
