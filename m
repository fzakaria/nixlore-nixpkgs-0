From: "Abdullah Imad" <me@imad.nyc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] libtinyiiod: init at 0.1
Date: Fri, 06 Feb 2026 19:31:09 +0000
Message-ID: <487734.patch.63b8203de0f6@nixpkgs.nixlore.dev>
In-Reply-To: <487734@nixpkgs.nixlore.dev>
References: <487734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487734/commits/63b8203de0f6dfcd4d0d40ced62ed6cbd56b45ee
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtinyiiod/package.nix | 36 +++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/li/libtinyiiod/package.nix

diff --git a/pkgs/by-name/li/libtinyiiod/package.nix b/pkgs/by-name/li/libtinyiiod/package.nix
new file mode 100644
index 000000000000..52ad038bb29f
--- /dev/null
+++ b/pkgs/by-name/li/libtinyiiod/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libtinyiiod";
+  version = "0.1";
+
+  src = fetchFromGitHub {
+    owner = "analogdevicesinc";
+    repo = "libtinyiiod";
+    tag = "v${version}";
+    hash = "sha256-SfgArxiIQG5dPBsb2vOaJKqzmc/jwDxaKQ/hO8A2it4=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [
+    "-DBUILD_EXAMPLES=OFF"
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tiny IIO daemon implementation";
+    homepage = "https://github.com/analogdevicesinc/libtinyiiod";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ imadnyc ];
+    platforms = lib.platforms.linux;
+  };
+}
