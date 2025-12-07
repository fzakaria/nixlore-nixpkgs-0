From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/31] freebsd.libncurses-form: init
Date: Sun, 07 Dec 2025 05:39:21 +0000
Message-ID: <468621.patch.e5516ab15c87@nixpkgs.nixlore.dev>
In-Reply-To: <468621@nixpkgs.nixlore.dev>
References: <468621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468621/commits/e5516ab15c870e95deac99ae3037e93282c4d521
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bsd/freebsd/pkgs/libncurses-form.nix       | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/libncurses-form.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libncurses-form.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libncurses-form.nix
new file mode 100644
index 000000000000..81acde8cf242
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libncurses-form.nix
@@ -0,0 +1,18 @@
+{
+  mkDerivation,
+  libncurses-tinfo,
+  libncurses,
+}:
+mkDerivation {
+  pname = "ncurses-form";
+  path = "lib/ncurses/form";
+  extraPaths = [
+    "lib/ncurses"
+    "contrib/ncurses"
+    "lib/Makefile.inc"
+  ];
+  buildInputs = [
+    libncurses-tinfo
+    libncurses
+  ];
+}
