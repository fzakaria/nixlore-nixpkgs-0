From: "aiwao" <233898056+aiwao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cssmodules-language-server: init at 1.5.2
Date: Mon, 04 May 2026 15:53:18 +0000
Message-ID: <516551.patch.4e3e6085d00d@nixpkgs.nixlore.dev>
In-Reply-To: <516551@nixpkgs.nixlore.dev>
References: <516551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516551/commits/4e3e6085d00d31f8ef0975acffbf32192a4b10aa
X-GitHub-Login: aiwao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: nicknb <nicknb@posteo.com>
---
 .../cs/cssmodules-language-server/package.nix | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/cs/cssmodules-language-server/package.nix

diff --git a/pkgs/by-name/cs/cssmodules-language-server/package.nix b/pkgs/by-name/cs/cssmodules-language-server/package.nix
new file mode 100644
index 000000000000..fe46ac5b6d8e
--- /dev/null
+++ b/pkgs/by-name/cs/cssmodules-language-server/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "cssmodules-language-server";
+  version = "1.5.2";
+  __structuredAttrs = true;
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
+    maintainers = with lib.maintainers; [
+      nicknb
+      aiwao
+    ];
+    mainProgram = "cssmodules-language-server";
+    platforms = lib.platforms.unix;
+  };
+})
