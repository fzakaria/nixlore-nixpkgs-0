From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/26] freebsd.autofs: init
Date: Fri, 06 Mar 2026 20:16:25 +0000
Message-ID: <497339.patch.17d8804ebe2c@nixpkgs.nixlore.dev>
In-Reply-To: <497339@nixpkgs.nixlore.dev>
References: <497339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497339/commits/17d8804ebe2c624788f4b3fccd480f785773f06f
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Audrey Dutcher <audrey@rhelmot.io>
---
 pkgs/os-specific/bsd/freebsd/pkgs/autofs.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/autofs.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/autofs.nix b/pkgs/os-specific/bsd/freebsd/pkgs/autofs.nix
new file mode 100644
index 000000000000..a1aa1f03df5f
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/autofs.nix
@@ -0,0 +1,17 @@
+{
+  mkDerivation,
+  flex,
+}:
+mkDerivation {
+  path = "usr.sbin/autofs";
+  extraPaths = [
+    "sys/fs/autofs"
+  ];
+  outputs = [
+    "out"
+    "debug"
+  ];
+  extraNativeBuildInputs = [
+    flex
+  ];
+}
