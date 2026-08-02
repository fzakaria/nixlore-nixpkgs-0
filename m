From: "yaaaarn" <git@yarncat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] overused-grotesk: init at 0.5-alpha.2
Date: Sun, 02 Aug 2026 09:24:57 +0000
Message-ID: <548371.patch.821d02ef62c4@nixpkgs.nixlore.dev>
In-Reply-To: <548371@nixpkgs.nixlore.dev>
References: <548371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548371/commits/821d02ef62c43cbf5a7c0f9eb7d36bba469e42b1
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/overused-grotesk/package.nix | 33 ++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ov/overused-grotesk/package.nix

diff --git a/pkgs/by-name/ov/overused-grotesk/package.nix b/pkgs/by-name/ov/overused-grotesk/package.nix
new file mode 100644
index 000000000000..3df4974ead94
--- /dev/null
+++ b/pkgs/by-name/ov/overused-grotesk/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  installFonts,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "overused-grotesk";
+  version = "0.5-alpha.2";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchzip {
+    url = "https://github.com/RandomMaerks/Overused-Grotesk/releases/download/v${finalAttrs.version}/OverusedGrotesk-v${finalAttrs.version}.zip";
+    stripRoot = false;
+    hash = "sha256-XNylWbD9ZjEAcIUNCQECEy4ATlTlrzXrKP4Fb5YSCUw=";
+  };
+
+  nativeBuildInputs = [ installFonts ];
+
+  sourceRoot = "${finalAttrs.src.name}/ttf";
+
+  meta = {
+    homepage = "https://randommaerks.github.io/overused-grotesk";
+    changelog = "https://github.com/RandomMaerks/Overused-Grotesk/releases";
+    description = "A variable sans serif typeface inspired by the classic neo-grotesk Swiss design";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ yarn ];
+  };
+})
