From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] q6voiced: init at 0.3.1
Date: Sun, 26 Jul 2026 14:22:38 +0000
Message-ID: <545969.patch.01029316ac7a@nixpkgs.nixlore.dev>
In-Reply-To: <545969@nixpkgs.nixlore.dev>
References: <545969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545969/commits/01029316ac7ab673e943d0840e6d3fe370a6c777
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/q6/q6voiced/package.nix | 53 ++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/q6/q6voiced/package.nix

diff --git a/pkgs/by-name/q6/q6voiced/package.nix b/pkgs/by-name/q6/q6voiced/package.nix
new file mode 100644
index 000000000000..7959c1c13f8f
--- /dev/null
+++ b/pkgs/by-name/q6/q6voiced/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  systemd,
+  alsa-lib,
+  dbus,
+  pkg-config,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "q6voiced";
+  version = "0.3.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.postmarketos.org";
+    owner = "postmarketOS";
+    repo = "q6voiced";
+    tag = finalAttrs.version;
+    hash = "sha256-VvhDaejcvCERU8oDgsjl3IuV5a8RjkA+pH8PJRHJWJs=";
+  };
+
+  mesonFlags = [
+    # point to /etc/q6voiced/q6voiced.conf at runtime
+    "--datadir=/etc"
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    systemd
+    dbus
+    alsa-lib
+  ];
+
+  meta = {
+    description = "Userspace daemon for the QDSP6 voice call audio driver";
+    homepage = "https://gitlab.postmarketos.org/postmarketOS/q6voiced";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ matthewcroughan ];
+    mainProgram = "q6voiced";
+    platforms = lib.platforms.linux;
+  };
+})
