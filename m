From: "adam" <me@adamperkowski.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prettier-plugin-jinja-template: init at 2.1.0
Date: Tue, 09 Dec 2025 01:13:07 +0000
Message-ID: <469140.patch.8488e4a704fe@nixpkgs.nixlore.dev>
In-Reply-To: <469140@nixpkgs.nixlore.dev>
References: <469140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469140/commits/8488e4a704fe0eaea956984498bbae026bbe73af
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/pr/prettier-plugin-jinja-template/package.nix

diff --git a/pkgs/by-name/pr/prettier-plugin-jinja-template/package.nix b/pkgs/by-name/pr/prettier-plugin-jinja-template/package.nix
new file mode 100644
index 000000000000..13c7ed9ef140
--- /dev/null
+++ b/pkgs/by-name/pr/prettier-plugin-jinja-template/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "prettier-plugin-jinja-template";
+  version = "2.1.0";
+
+  src = fetchFromGitHub {
+    owner = "davidodenwald";
+    repo = "prettier-plugin-jinja-template";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qAmN4VJCJana7YbrQC/51JKCbP2DN10HpIt+S88yvPE=";
+  };
+
+  npmDepsHash = "sha256-/m0+z2fSwX77zRY4Yg4xdyI/ZEzAKNUuicaqz0b8f5w=";
+
+  passthru.update-script = nix-update-script { };
+
+  meta = {
+    description = "Formatter plugin for Jinja2 template files";
+    homepage = "https://github.com/davidodenwald/prettier-plugin-jinja-template";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ adamperkowski ];
+    mainProgram = "prettier-plugin-jinja-template";
+  };
+})
