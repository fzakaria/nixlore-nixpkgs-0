From: "Sir0ne" <vivian@hausofwong.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-ilo-sitelen: init at 0-unstable-2023-02-14
Date: Wed, 10 Jun 2026 08:40:29 +0000
Message-ID: <530264.patch.7b451d32597c@nixpkgs.nixlore.dev>
In-Reply-To: <530264@nixpkgs.nixlore.dev>
References: <530264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530264/commits/7b451d32597caaecf8676bf20da4304fa92830e4
X-GitHub-Login: Sir0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/fc/fcitx5-ilo-sitelen/package.nix | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/fc/fcitx5-ilo-sitelen/package.nix

diff --git a/pkgs/by-name/fc/fcitx5-ilo-sitelen/package.nix b/pkgs/by-name/fc/fcitx5-ilo-sitelen/package.nix
new file mode 100644
index 000000000000..8657f0f24851
--- /dev/null
+++ b/pkgs/by-name/fc/fcitx5-ilo-sitelen/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fcitx5,
+  cmake,
+  pkg-config
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fcitx5-ilo-sitelen";
+  version = "0-unstable-2023-2-14";
+
+  src = fetchFromGitHub {
+    owner = "0x182d4454fb211940";
+    repo = "ilo-sitelen";
+    rev = "42be249c27efc21173984bf538e94ba5bb130695";
+    hash = "sha256-caQVPBPuZjOwbtcDhxAdmG7PHXe50OeSLkSBoCtMcrQ=";
+  };
+  
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    fcitx5
+  ];
+
+  meta = {
+    description = "Input method for Sitelen Pona";
+    homepage = "https://github.com/0x182d4454fb211940/ilo-sitelen";
+    maintainers = with lib.maintainers; [ toadhog ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.mit;
+  };
+})
