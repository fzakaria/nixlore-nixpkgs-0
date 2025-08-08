From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tomlc17: init at 250712
Date: Fri, 08 Aug 2025 16:16:44 +0000
Message-ID: <432041.patch.52f6dc3efc4c@nixpkgs.nixlore.dev>
In-Reply-To: <432041@nixpkgs.nixlore.dev>
References: <432041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432041/commits/52f6dc3efc4cbf926c58442b48bb440eaf5420da
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/to/tomlc17/package.nix | 35 +++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/to/tomlc17/package.nix

diff --git a/pkgs/by-name/to/tomlc17/package.nix b/pkgs/by-name/to/tomlc17/package.nix
new file mode 100644
index 000000000000..d8269d8c53db
--- /dev/null
+++ b/pkgs/by-name/to/tomlc17/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tomlc17";
+  version = "250712";
+
+  src = fetchFromGitHub {
+    owner = "cktan";
+    repo = "tomlc17";
+    tag = "R${finalAttrs.version}";
+    hash = "sha256-0if07Zj7Og+DBc/gxmAEHQh7QwAo8C/4S+x9IttEUjI=";
+  };
+
+  doCheck = false; # tries to download toml-test suite
+
+  installFlags = [
+    "prefix=${placeholder "out"}"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/cktan/tomlc17";
+    changelog = "https://github.com/cktan/tomlc17/releases/tag/R${finalAttrs.version}";
+    description = "TOML parser in C17";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ marcin-serwin ];
+    platforms = with lib.platforms; unix;
+  };
+})
