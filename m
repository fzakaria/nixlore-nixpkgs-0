From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mdio-tools: init at 1.3.1
Date: Thu, 30 Oct 2025 04:19:21 +0000
Message-ID: <456896.patch.21124ba61b02@nixpkgs.nixlore.dev>
In-Reply-To: <456896@nixpkgs.nixlore.dev>
References: <456896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456896/commits/21124ba61b0291bbad7c3dac526eaca74ecaf7e3
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdio-tools/package.nix | 41 ++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/md/mdio-tools/package.nix

diff --git a/pkgs/by-name/md/mdio-tools/package.nix b/pkgs/by-name/md/mdio-tools/package.nix
new file mode 100644
index 000000000000..4f797a0fdbc0
--- /dev/null
+++ b/pkgs/by-name/md/mdio-tools/package.nix
@@ -0,0 +1,41 @@
+{
+  autoreconfHook,
+  fetchFromGitHub,
+  lib,
+  libmnl,
+  pkg-config,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mdio-tools";
+  version = "1.3.1";
+
+  src = fetchFromGitHub {
+    owner = "wkz";
+    repo = "mdio-tools";
+    tag = finalAttrs.version;
+    hash = "sha256-NomChJrYwMDPXNw5r2p11kGfYUvJBHCdLXy1SA8kOaM=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+  buildInputs = [ libmnl ];
+
+  postPatch = ''
+    substituteInPlace configure.ac \
+      --replace-fail "git describe --always --dirty --tags" "echo ${finalAttrs.version}"
+  '';
+
+  meta = {
+    description = "Low-level debug tools for MDIO devices";
+    homepage = "https://github.com/wkz/mdio-tools";
+    changelog = "https://github.com/wkz/mdio-tools/blob/${finalAttrs.src.rev}/ChangeLog.md";
+    license = lib.licenses.gpl2Only;
+    maintainers = [ lib.maintainers.jmbaur ];
+    mainProgram = "mdio";
+    platforms = lib.platforms.linux;
+  };
+})
