From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pingfs: init at 0-unstable-2020-05-24
Date: Sun, 30 Nov 2025 18:19:44 +0000
Message-ID: <466628.patch.447effe32d32@nixpkgs.nixlore.dev>
In-Reply-To: <466628@nixpkgs.nixlore.dev>
References: <466628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466628/commits/447effe32d32d251abf6c075350e6d8e5e06ad91
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/pi/pingfs/package.nix | 50 ++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/pi/pingfs/package.nix

diff --git a/pkgs/by-name/pi/pingfs/package.nix b/pkgs/by-name/pi/pingfs/package.nix
new file mode 100644
index 000000000000..bc9041ef5558
--- /dev/null
+++ b/pkgs/by-name/pi/pingfs/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  installShellFiles,
+  pkg-config,
+  fuse,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pingfs";
+  version = "0-unstable-2020-05-24";
+
+  src = fetchFromGitHub {
+    owner = "yarrick";
+    repo = "pingfs";
+    rev = "f2f2b5ff1893d0531d0a0d1ea2ae96b52dcf780e";
+    hash = "sha256-G0j2vJ2cnmj9TgZ9WHAq/3a7ZD269rLbNtxgm2WHKMs=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ];
+
+  buildInputs = [
+    fuse
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    installBin pingfs
+
+    runHook postInstall
+  '';
+
+  env.NIX_CFLAGS_COMPILE = "-D_FILE_OFFSET_BITS=64";
+
+  meta = {
+    description = "Store your data in ICMP ping packets";
+    homepage = "https://code.kryo.se/pingfs/";
+    downloadPage = "https://github.com/yarrick/pingfs";
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    license = lib.licenses.isc;
+    platforms = lib.platforms.linux;
+  };
+})
