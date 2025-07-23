From: "Nika Krasnova" <nika@nikableh.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wmidump: init at 0-unstable-2026-03-13
Date: Wed, 23 Jul 2025 17:42:09 +0000
Message-ID: <427818.patch.52f4046c1377@nixpkgs.nixlore.dev>
In-Reply-To: <427818@nixpkgs.nixlore.dev>
References: <427818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427818/commits/52f4046c13774ac66122fbadb25f0955c23566c6
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wm/wmidump/package.nix | 32 +++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/wm/wmidump/package.nix

diff --git a/pkgs/by-name/wm/wmidump/package.nix b/pkgs/by-name/wm/wmidump/package.nix
new file mode 100644
index 000000000000..edb6eba19127
--- /dev/null
+++ b/pkgs/by-name/wm/wmidump/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation {
+  pname = "wmidump";
+  version = "0-unstable-2026-03-13";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "iksaif";
+    repo = "wmidump";
+    rev = "9c3109cb9b24b8b989bc57ba829d5b1c48b82a96";
+    hash = "sha256-MQySsGxvCYOaiuNzjlkhafLu3EawqOvfewSmIR0zBeM=";
+  };
+
+  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  meta = {
+    description = "Dump WMI informations from ACPI tables";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "wmidump";
+    homepage = "https://github.com/iksaif/wmidump";
+    maintainers = [ lib.maintainers.nikableh ];
+  };
+}
