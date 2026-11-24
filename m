From: "squat" <lserven@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] putioarr: init at v0.6.17
Date: Tue, 24 Nov 2026 11:30:50 +0000
Message-ID: <592527.patch.b99195c644fc@nixpkgs.nixlore.dev>
In-Reply-To: <592527@nixpkgs.nixlore.dev>
References: <592527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592527/commits/b99195c644fc66873b44dbf7ebd5219e3e9a406b
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduce [putioarr](https://github.com/wouterdebie/putioarr), an *arr->putio proxy.
Nixpkgs already has broad support for *arr ecosystem packages.
---
 pkgs/by-name/pu/putioarr/package.nix | 29 ++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/pu/putioarr/package.nix

diff --git a/pkgs/by-name/pu/putioarr/package.nix b/pkgs/by-name/pu/putioarr/package.nix
new file mode 100644
index 000000000000..3e4e7f57720f
--- /dev/null
+++ b/pkgs/by-name/pu/putioarr/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "putioarr";
+  version = "0.6.17";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "wouterdebie";
+    repo = "putioarr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZFVj0ubuC6cjKpVMpgCNkqH1bikVIuc0UFhodZt2KGA=";
+  };
+
+  cargoHash = "sha256-vK5O2s5r+tvinE1HBowEjVNYzD1UceQWYCZE0WrBN80=";
+
+  meta = {
+    description = "put.io to sonarr/radarr/whisparr proxy";
+    homepage = "https://github.com/wouterdebie/putioarr";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.squat ];
+    mainProgram = "putioarr";
+  };
+})
