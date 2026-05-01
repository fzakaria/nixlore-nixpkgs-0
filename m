From: "gwg313" <gwg313@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] repeater: init at 0.1.9
Date: Fri, 01 May 2026 02:13:16 +0000
Message-ID: <515274.patch.270ecfb674e0@nixpkgs.nixlore.dev>
In-Reply-To: <515274@nixpkgs.nixlore.dev>
References: <515274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515274/commits/270ecfb674e020b7e94c20f37e10c18f4fc70684
X-GitHub-Login: gwg313
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: gwg313 <gwg313@pm.me>
---
 pkgs/by-name/re/repeater/package.nix | 49 ++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/re/repeater/package.nix

diff --git a/pkgs/by-name/re/repeater/package.nix b/pkgs/by-name/re/repeater/package.nix
new file mode 100644
index 000000000000..c081115209d8
--- /dev/null
+++ b/pkgs/by-name/re/repeater/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  bzip2,
+  sqlite,
+  vulkan-loader,
+  zstd,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "repeater";
+  version = "0.1.9";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "shaankhosla";
+    repo = "repeater";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vkiDJ9hGEa9PCaNjgGJAvAFGUxXJK04ezvXyAmJB3bk=";
+  };
+
+  cargoHash = "sha256-/ttQpk9JnSRhE/VOJlz60LpV1PJ/spzXQ1EPLcox1mw=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    bzip2
+    sqlite
+    vulkan-loader
+    zstd
+  ];
+
+  env = {
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+  };
+
+  meta = {
+    description = "Spaced repetition, in your terminal";
+    homepage = "https://github.com/shaankhosla/repeater";
+    changelog = "https://github.com/shaankhosla/repeater/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ gwg313 ];
+    mainProgram = "repeater";
+  };
+})
