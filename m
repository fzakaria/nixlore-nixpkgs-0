From: "EchoDelfino" <echodelfino@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wgephemeralpeer: init at 1.0.6
Date: Mon, 21 Sep 2026 05:56:05 +0000
Message-ID: <565422.patch.df6b088509f2@nixpkgs.nixlore.dev>
In-Reply-To: <565422@nixpkgs.nixlore.dev>
References: <565422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565422/commits/df6b088509f2f557b08b95a22f413f9616bdf585
X-GitHub-Login: EchoDelfino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wg/wgephemeralpeer/package.nix | 27 +++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/wg/wgephemeralpeer/package.nix

diff --git a/pkgs/by-name/wg/wgephemeralpeer/package.nix b/pkgs/by-name/wg/wgephemeralpeer/package.nix
new file mode 100644
index 000000000000..793b50f6ea81
--- /dev/null
+++ b/pkgs/by-name/wg/wgephemeralpeer/package.nix
@@ -0,0 +1,27 @@
+{
+  fetchFromGitHub,
+  buildGoModule,
+  lib,
+}:
+
+buildGoModule rec {
+  pname = "wgephemeralpeer";
+  version = "1.0.6";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mullvad";
+    repo = "wgephemeralpeer";
+    rev = "v${version}";
+    hash = "sha256-Dut6XnWWjtrmuuCxqwdLN4rnicXp1+MgZLkmmnCaZUc=";
+  };
+
+  vendorHash = null;
+
+  meta = {
+    description = "Mullvad Post-Quantum-secure WireGuard tunnels for vanilla WireGuard and custom integrations";
+    homepage = "https://github.com/mullvad/wgephemeralpeer";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ EchoDelfino ];
+  };
+}
