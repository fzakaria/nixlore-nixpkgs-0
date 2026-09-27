From: "Wu, Zhenyu" <wuzhenyu@ustc.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] make-ls: init at 0.1.25
Date: Sun, 27 Sep 2026 15:49:10 +0000
Message-ID: <567540.patch.3622afaced9b@nixpkgs.nixlore.dev>
In-Reply-To: <567540@nixpkgs.nixlore.dev>
References: <567540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567540/commits/3622afaced9ba40431c4ff5ccd8203e5c9a2bd2d
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/make-ls/package.nix | 37 +++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ma/make-ls/package.nix

diff --git a/pkgs/by-name/ma/make-ls/package.nix b/pkgs/by-name/ma/make-ls/package.nix
new file mode 100644
index 000000000000..867839da5d40
--- /dev/null
+++ b/pkgs/by-name/ma/make-ls/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "make-ls";
+  version = "0.1.25";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "owenrumney";
+    repo = "make-ls";
+    rev = "v" + finalAttrs.version;
+    sha256 = "sha256-0E/aUbhlRliAL8aLOINuWm7YyzVtTpzq5jJiVEGk38Y=";
+  };
+
+  goPackagePath = "github.com/owenrumney/make-ls";
+
+  subPackages = [ "cmd/make-ls" ];
+
+  vendorHash = "sha256-HJYqbYDN7HslR4Zar2JnO/xbwgKFffH8tMrUAHYnzFU=";
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Language Server for Makefiles";
+    homepage = "https://github.com/owenrumney/make-ls";
+    license = licenses.mit;
+    maintainers = with maintainers; [ Freed-Wu ];
+    platforms = platforms.all;
+    mainProgram = "make-ls";
+  };
+})
