From: "Maxim Moskalets" <Maxim.Moskalets@kaspersky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spi-tools: init at 1.0.2
Date: Sat, 15 Nov 2025 20:13:21 +0000
Message-ID: <462036.patch.8c92c5d6d889@nixpkgs.nixlore.dev>
In-Reply-To: <462036@nixpkgs.nixlore.dev>
References: <462036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462036/commits/8c92c5d6d8892797b85c444f30754570e86b6d24
X-GitHub-Login: maxmosk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spi-tools/package.nix | 30 +++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/sp/spi-tools/package.nix

diff --git a/pkgs/by-name/sp/spi-tools/package.nix b/pkgs/by-name/sp/spi-tools/package.nix
new file mode 100644
index 000000000000..269d933f3f61
--- /dev/null
+++ b/pkgs/by-name/sp/spi-tools/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "spi-tools";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "cpb-";
+    repo = "spi-tools";
+    tag = finalAttrs.version;
+    hash = "sha256-lrdoO4ZsZCf0pt1SSL5w4rXVuYzlkJZQpditYt61nUw=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+
+  meta = {
+    description = "Simple command line tools to help using Linux spidev devices";
+    homepage = "https://github.com/cpb-/spi-tools";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ maxmosk ];
+  };
+})
