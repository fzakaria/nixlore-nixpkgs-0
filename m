From: "Ananth Bhaskararaman" <antsub@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ripe-atlas-software-probe: init at 5120
Date: Mon, 17 Nov 2025 17:20:18 +0000
Message-ID: <462627.patch.b25caa972c8f@nixpkgs.nixlore.dev>
In-Reply-To: <462627@nixpkgs.nixlore.dev>
References: <462627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462627/commits/b25caa972c8f27bd30ee994eef371ea332e28356
X-GitHub-Login: ananthb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ananth Bhaskararaman <antsub@gmail.com>
---
 .../ri/ripe-atlas-software-probe/package.nix  | 54 +++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/ri/ripe-atlas-software-probe/package.nix

diff --git a/pkgs/by-name/ri/ripe-atlas-software-probe/package.nix b/pkgs/by-name/ri/ripe-atlas-software-probe/package.nix
new file mode 100644
index 000000000000..46a8c8edd88e
--- /dev/null
+++ b/pkgs/by-name/ri/ripe-atlas-software-probe/package.nix
@@ -0,0 +1,54 @@
+{
+  autoreconfHook,
+  fetchFromGitHub,
+  lib,
+  openssl,
+  python3,
+  stdenv,
+}:
+
+let
+  pname = "ripe-atlas-software-probe";
+  version = "5120";
+in
+stdenv.mkDerivation {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "RIPE-NCC";
+    repo = pname;
+    rev = "${version}";
+    hash = "sha256-rjhLLeUj6US76/joRVBmYeqKsPVE5KzZGdE4eEilEKI=";
+  };
+
+  configureFlags = [
+    "--with-probe-type=generic"
+    "--disable-chown"
+    "--disable-systemd"
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+
+  buildInputs = [
+    openssl
+    python3
+  ];
+
+  hardeningDisable = [ "format" ];
+
+  meta = {
+    description = ''
+      RIPE Atlas is a global network of probes that measure Internet connectivity and
+      reachability, providing an unprecedented understanding of the state of the
+      Internet in real time.
+
+      This project contains the probe code that powers software probes.
+    '';
+    homepage = "https://github.com/RIPE-NCC/ripe-atlas-software-probe";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ ananthb ];
+  };
+}
