From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corosync-qdevice: init at 3.0.4
Date: Wed, 26 Nov 2025 13:18:08 +0000
Message-ID: <465256.patch.103c21c0677e@nixpkgs.nixlore.dev>
In-Reply-To: <465256@nixpkgs.nixlore.dev>
References: <465256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465256/commits/103c21c0677e6339579eb0a3ad94b89fdeb16c99
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/corosync-qdevice/package.nix | 60 ++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/co/corosync-qdevice/package.nix

diff --git a/pkgs/by-name/co/corosync-qdevice/package.nix b/pkgs/by-name/co/corosync-qdevice/package.nix
new file mode 100644
index 000000000000..09835206d2f4
--- /dev/null
+++ b/pkgs/by-name/co/corosync-qdevice/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  corosync,
+  libqb,
+  nss,
+  nspr,
+  systemd,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "corosync-qdevice";
+  version = "3.0.4";
+
+  src = fetchFromGitHub {
+    owner = "corosync";
+    repo = "corosync-qdevice";
+    rev = "v${version}";
+    hash = "sha256-JJYD1owtTtXW2yTZNhponzd6Sbj6zjfhein20m/7DQw=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    corosync
+    libqb
+    nss
+    nspr
+    systemd
+  ];
+
+  configureFlags = [
+    "--sysconfdir=/etc"
+    "--localstatedir=/var"
+    "--enable-systemd"
+  ];
+
+  installFlags = [
+    "sysconfdir=$(out)/etc"
+    "localstatedir=$(out)/var"
+    "COROSYSCONFDIR=$(out)/etc/corosync"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = with lib; {
+    description = "Corosync Cluster Engine Qdevice";
+    homepage = "https://github.com/corosync/corosync-qdevice";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ x123 ];
+    #platforms = platforms.linux;
+  };
+}
