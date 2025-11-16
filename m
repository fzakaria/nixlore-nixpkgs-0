From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tqftpserv: init at 1.1
Date: Sun, 16 Nov 2025 15:48:35 +0000
Message-ID: <462279.patch.d34044c5e214@nixpkgs.nixlore.dev>
In-Reply-To: <462279@nixpkgs.nixlore.dev>
References: <462279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462279/commits/d34044c5e214de43554c6d151574a6c16d87cd80
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tq/tqftpserv/package.nix | 49 +++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/tq/tqftpserv/package.nix

diff --git a/pkgs/by-name/tq/tqftpserv/package.nix b/pkgs/by-name/tq/tqftpserv/package.nix
new file mode 100644
index 000000000000..e8541d26f6d4
--- /dev/null
+++ b/pkgs/by-name/tq/tqftpserv/package.nix
@@ -0,0 +1,49 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  qrtr,
+  meson,
+  zstd,
+  pkg-config,
+  systemd,
+  ninja,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tqftpserv";
+  version = "1.1";
+
+  src = fetchFromGitHub {
+    owner = "linux-msm";
+    repo = "tqftpserv";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Djw2rx1FXYYPXs6Htq7jWcgeXFvfCUoeidKtYUvTqZU=";
+  };
+
+  buildInputs = [
+    qrtr
+    zstd
+    systemd
+  ];
+
+  nativeBuildInputs = [
+    meson
+    pkg-config
+    ninja
+  ];
+
+  postPatch = ''
+    substituteInPlace translate.c --replace-fail '/lib/firmware/' '/run/current-system/sw/share/uncompressed-firmware'
+  '';
+
+  installFlags = [ "prefix=$(out)" ];
+
+  meta = with lib; {
+    maintainers = with maintainers; [ matthewcroughan ];
+    description = "Trivial File Transfer Protocol server over AF_QIPCRTR";
+    homepage = "https://github.com/andersson/tqftpserv";
+    license = licenses.bsd3;
+    platforms = platforms.aarch64;
+  };
+})
