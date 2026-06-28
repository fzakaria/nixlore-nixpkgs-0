From: "eveeifyeve" <kbkk7250@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rift-wm: init at 0.4.3
Date: Sun, 28 Jun 2026 18:07:48 +0000
Message-ID: <536390.patch.04e31ca14a42@nixpkgs.nixlore.dev>
In-Reply-To: <536390@nixpkgs.nixlore.dev>
References: <536390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536390/commits/04e31ca14a42f0b1f83d1498f5ba2f5db7c4a64f
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: nix-init 0.3.6
---
 pkgs/by-name/ri/rift-wm/package.nix | 35 +++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ri/rift-wm/package.nix

diff --git a/pkgs/by-name/ri/rift-wm/package.nix b/pkgs/by-name/ri/rift-wm/package.nix
new file mode 100644
index 000000000000..981b86abaa4b
--- /dev/null
+++ b/pkgs/by-name/ri/rift-wm/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  apple-sdk,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rift-wm";
+  version = "0.4.3";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "acsandmann";
+    repo = "rift";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oOVNq4/hdiRcCbc9kaMxynnq2gXVezviQRTvjrdkfPs=";
+  };
+
+  nativeBuildInputs = [
+    apple-sdk
+  ];
+
+  cargoHash = "sha256-eb3Z5NIUusJApQWa6sDMRP//Y0BOToQsEIhQqqR728o=";
+
+  meta = {
+    description = "Tiling window manager for macos";
+    homepage = "https://github.com/acsandmann/rift";
+    changelog = "https://github.com/acsandmann/rift/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ eveeifyeve ];
+    mainProgram = "rift";
+    platforms = lib.platforms.darwin;
+  };
+})
