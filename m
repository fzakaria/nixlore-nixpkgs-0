From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/26] freebsd.logger: init
Date: Fri, 06 Mar 2026 20:16:31 +0000
Message-ID: <497339.patch.bbfb0d85c6c8@nixpkgs.nixlore.dev>
In-Reply-To: <497339@nixpkgs.nixlore.dev>
References: <497339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497339/commits/bbfb0d85c6c8c183b580fdc700c760914303fc06
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Audrey Dutcher <audrey@rhelmot.io>
---
 pkgs/os-specific/bsd/freebsd/pkgs/logger.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/logger.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/logger.nix b/pkgs/os-specific/bsd/freebsd/pkgs/logger.nix
new file mode 100644
index 000000000000..56e54d942724
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/logger.nix
@@ -0,0 +1,16 @@
+{
+  mkDerivation,
+  libcapsicum,
+  libcasper,
+}:
+mkDerivation {
+  path = "usr.bin/logger";
+  outputs = [
+    "out"
+    "debug"
+  ];
+  buildInputs = [
+    libcasper
+    libcapsicum
+  ];
+}
