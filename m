From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kiorg: init at 1.5.2
Date: Fri, 03 Apr 2026 01:08:59 +0000
Message-ID: <506181.patch.21882aeffad3@nixpkgs.nixlore.dev>
In-Reply-To: <506181@nixpkgs.nixlore.dev>
References: <506181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506181/commits/21882aeffad347ee74db997123fbbcf4e52248ce
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kiorg/package.nix | 38 +++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ki/kiorg/package.nix

diff --git a/pkgs/by-name/ki/kiorg/package.nix b/pkgs/by-name/ki/kiorg/package.nix
new file mode 100644
index 000000000000..aa4a529b04f5
--- /dev/null
+++ b/pkgs/by-name/ki/kiorg/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  openssl,
+  pkg-config,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "kiorg";
+  version = "1.5.2";
+
+  src = fetchFromGitHub {
+    owner = "houqp";
+    repo = "kiorg";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gagC6qpWJvNf3aMJyKU5dQLGYk2vZwURi86ISc3JqFU=";
+  };
+
+  cargoHash = "sha256-prZHwCrLzAhwuiENN89MPHO0VHGCkWmMh/qGgzfwwzU=";
+
+  useNextest = true;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  meta = {
+    description = "A hacker's file manager with VIM inspired keybind";
+    homepage = "https://github.com/houqp/kiorg";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.ambroisie ];
+    mainProgram = "kiorg";
+  };
+})
