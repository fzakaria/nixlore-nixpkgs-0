From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kmein@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flake-du: init at 0.1.0
Date: Tue, 05 May 2026 18:22:51 +0000
Message-ID: <516967.patch.f6efcb8613c8@nixpkgs.nixlore.dev>
In-Reply-To: <516967@nixpkgs.nixlore.dev>
References: <516967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516967/commits/f6efcb8613c8b7b5aa75b07f7dfc32c9a10ebb7b
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flake-du/package.nix | 29 ++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/fl/flake-du/package.nix

diff --git a/pkgs/by-name/fl/flake-du/package.nix b/pkgs/by-name/fl/flake-du/package.nix
new file mode 100644
index 000000000000..5f722207eea3
--- /dev/null
+++ b/pkgs/by-name/fl/flake-du/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  rustPlatform,
+  fetchgit,
+}:
+let
+  version = "0.1.0";
+in
+rustPlatform.buildRustPackage {
+  pname = "flake-du";
+  inherit version;
+
+  src = fetchgit {
+    url = "https://github.com/kmein/flake-du";
+    rev = "v${version}";
+    sha256 = "sha256-+YfQRi6QE4xNUcIcEc9HWIbnin6GCVp4SYrjvBwksys=";
+  };
+
+  cargoHash = "sha256-DYVT9jM9WcgoVSOnoUIWWR9EmNywR1f4xZOAzkbNkCk=";
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Tool for managing flake inputs with disk usage insights";
+    license = lib.licenses.mit;
+    homepage = "https://github.com/kmein/flake-du";
+    maintainers = [ lib.maintainers.kmein ];
+  };
+}
