From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] corosync-qdevice: init at 3.0.4
Date: Wed, 26 Nov 2025 13:38:11 +0000
Message-ID: <465265.patch.3a1b46757828@nixpkgs.nixlore.dev>
In-Reply-To: <465265@nixpkgs.nixlore.dev>
References: <465265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465265/commits/3a1b467578287df38349eb663323f5c6bad2e593
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/corosync-qdevice/package.nix | 65 ++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/co/corosync-qdevice/package.nix

diff --git a/pkgs/by-name/co/corosync-qdevice/package.nix b/pkgs/by-name/co/corosync-qdevice/package.nix
new file mode 100644
index 000000000000..a6bbb1a29d14
--- /dev/null
+++ b/pkgs/by-name/co/corosync-qdevice/package.nix
@@ -0,0 +1,65 @@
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
+stdenv.mkDerivation (finalAttrs: {
+  pname = "corosync-qdevice";
+  version = "3.0.4";
+
+  src = fetchFromGitHub {
+    owner = "corosync";
+    repo = "corosync-qdevice";
+    tag = "v${finalAttrs.version}";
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
+  versionCheckProgram = "${placeholder "out"}/bin/corosync-qnetd";
+  versionCheckProgramArg = "-v";
+  doInstallCheck = true;
+
+  meta = with lib; {
+    description = "Corosync Cluster Engine Qdevice";
+    homepage = "https://github.com/corosync/corosync-qdevice";
+    changelog = "https://github.com/corosync/corosync-qdevice/releases/tag/v${finalAttrs.version}";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ x123 ];
+    mainProgram = "corosync-qdevice";
+    platforms = platforms.linux;
+  };
+})
