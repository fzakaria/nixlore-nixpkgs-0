From: "vars.leha44581" <vars.leha55481@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] audiomatch: init at 0.2.2
Date: Thu, 11 Sep 2025 12:52:38 +0000
Message-ID: <442026.patch.4d0a0437f486@nixpkgs.nixlore.dev>
In-Reply-To: <442026@nixpkgs.nixlore.dev>
References: <442026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442026/commits/4d0a0437f486294264f4253554c9611a6264ba64
X-GitHub-Login: Leha44581
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audiomatch/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/au/audiomatch/package.nix

diff --git a/pkgs/by-name/au/audiomatch/package.nix b/pkgs/by-name/au/audiomatch/package.nix
new file mode 100644
index 000000000000..94b884edc058
--- /dev/null
+++ b/pkgs/by-name/au/audiomatch/package.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  pkgs ? import <nixpkgs> { },
+}:
+pkgs.python312Packages.buildPythonPackage {
+  version = "0.2.2";
+  pname = "audiomatch";
+  format = "wheel";
+  src = builtins.fetchurl {
+    url = "https://files.pythonhosted.org/packages/3b/ae/0386e70df1ebfd27962c395dc1ac2f19c0c93d9536c098ee1178a714bb05/audiomatch-0.2.2-cp38-cp38-manylinux_2_5_x86_64.manylinux1_x86_64.manylinux_2_12_x86_64.manylinux2010_x86_64.whl";
+    sha256 = "1fjjzpgng19alv4q5kqqx2vc40vc2v4mrjrf1hrslhc7ni1xlkn7";
+  };
+
+  meta = {
+    homepage = "https://github.com/unmade/audiomatch";
+    description = "A small command-line tool to find similar audio files";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    mainProgram = "audiomatch";
+    maintainers = with lib.maintainers; [ leha44581 ];
+  };
+}
