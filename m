From: "GiggleSquid" <jack.connors@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raspi-utils: init at 0-unstable-2025-10-02
Date: Wed, 08 Oct 2025 13:13:12 +0000
Message-ID: <449925.patch.a87ef10fc4d3@nixpkgs.nixlore.dev>
In-Reply-To: <449925@nixpkgs.nixlore.dev>
References: <449925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449925/commits/a87ef10fc4d375b7fc3b7aa0a40e0e983d5280e9
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raspi-utils/package.nix | 53 +++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/ra/raspi-utils/package.nix

diff --git a/pkgs/by-name/ra/raspi-utils/package.nix b/pkgs/by-name/ra/raspi-utils/package.nix
new file mode 100644
index 000000000000..0515e11daa53
--- /dev/null
+++ b/pkgs/by-name/ra/raspi-utils/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  bashNonInteractive,
+  dtc,
+  gnutls,
+  python3,
+  perl,
+}:
+
+stdenv.mkDerivation {
+  pname = "raspi-utils";
+  version = "0-unstable-2025-10-02";
+
+  src = fetchFromGitHub {
+    owner = "raspberrypi";
+    repo = "utils";
+    rev = "9f61b87db715fe9729305e242de8412d8db4153c";
+    hash = "sha256-LAEAjxb6+lQKo2VUknkuZa5sK37k6SjF+imj/7qyOe4=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    bashNonInteractive
+    dtc
+    gnutls
+    python3
+    perl
+  ];
+
+  meta = {
+    description = "Collection of scripts and simple applications for interfacing with Raspberry Pi hardware";
+    homepage = "https://github.com/raspberrypi/utils";
+    license = lib.licenses.bsd3;
+    platforms = [
+      "armv6l-linux"
+      "armv7l-linux"
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+    maintainers = with lib.maintainers; [
+      gigglesquid
+      sfrijters
+    ];
+  };
+}
