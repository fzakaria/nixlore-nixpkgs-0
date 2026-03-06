From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/26] freebsd.sockstat: init
Date: Fri, 06 Mar 2026 20:16:12 +0000
Message-ID: <497339.patch.51e5a86ee8e5@nixpkgs.nixlore.dev>
In-Reply-To: <497339@nixpkgs.nixlore.dev>
References: <497339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497339/commits/51e5a86ee8e5562951cda19bc56071709e8ac01e
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os-specific/bsd/freebsd/pkgs/sockstat.nix | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/sockstat.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/sockstat.nix b/pkgs/os-specific/bsd/freebsd/pkgs/sockstat.nix
new file mode 100644
index 000000000000..30c85304c3dc
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/sockstat.nix
@@ -0,0 +1,23 @@
+{
+  mkDerivation,
+  libjail,
+  libxo,
+  libcasper,
+  libcapsicum,
+}:
+mkDerivation {
+  path = "usr.bin/sockstat";
+  outputs = [
+    "out"
+    "debug"
+  ];
+  buildInputs = [
+    libjail
+    libxo
+    libcasper
+    libcapsicum
+  ];
+  MK_TESTS = "no";
+
+  meta.mainProgram = "sockstat";
+}
