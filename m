From: "Greaka" <git@greaka.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xwin: init at 0.6.6
Date: Mon, 14 Jul 2025 22:51:29 +0000
Message-ID: <425230.patch.bcd2b58758c7@nixpkgs.nixlore.dev>
In-Reply-To: <425230@nixpkgs.nixlore.dev>
References: <425230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425230/commits/bcd2b58758c7cef83bd512107e4f066428b7e8f7
X-GitHub-Login: greaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xw/xwin/package.nix | 33 ++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/xw/xwin/package.nix

diff --git a/pkgs/by-name/xw/xwin/package.nix b/pkgs/by-name/xw/xwin/package.nix
new file mode 100644
index 000000000000..6dfdc333bede
--- /dev/null
+++ b/pkgs/by-name/xw/xwin/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "xwin";
+  version = "0.6.6";
+
+  src = fetchFromGitHub {
+    owner = "Jake-Shadle";
+    repo = "xwin";
+    tag = finalAttrs.version;
+    hash = "sha256-bow/TJ6aIXoNZDqCTlQYAMxEUiolby1axsKiLMk/jiA=";
+  };
+
+  cargoHash = "sha256-S/3EjlG0Dr/KKAYSFaX/aFh/CIc19Bv+rKYzKPWC+MI=";
+
+  # The check tests whether the header download succeeds
+  # The sandbox prohibits network access
+  doCheck = false;
+
+  meta = {
+    description = "Provide headers to link against msvc windows libs";
+    mainProgram = "xwin";
+    homepage = "https://github.com/Jake-Shadle/xwin";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ greaka ];
+  };
+})
