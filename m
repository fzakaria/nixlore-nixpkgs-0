From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/26] freebsd.uathload: init
Date: Fri, 06 Mar 2026 20:16:35 +0000
Message-ID: <497339.patch.b9565b5722d6@nixpkgs.nixlore.dev>
In-Reply-To: <497339@nixpkgs.nixlore.dev>
References: <497339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497339/commits/b9565b5722d63e527ccf7dfd12659f06770bfe15
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Audrey Dutcher <audrey@rhelmot.io>
---
 .../os-specific/bsd/freebsd/pkgs/uathload.nix | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/uathload.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/uathload.nix b/pkgs/os-specific/bsd/freebsd/pkgs/uathload.nix
new file mode 100644
index 000000000000..b6a9d3ed1407
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/uathload.nix
@@ -0,0 +1,20 @@
+{
+  mkDerivation,
+  bintrans,
+}:
+mkDerivation {
+  path = "usr.sbin/uathload";
+  extraPaths = [
+    "sys/contrib/dev/uath"
+  ];
+  outputs = [
+    "out"
+    "debug"
+  ];
+  extraNativeBuildInputs = [
+    bintrans
+  ];
+  postPatch = ''
+    substituteInPlace usr.sbin/uathload/uathload.c --replace-fail _PATH_FIRMWARE '"${builtins.placeholder "out"}/share/firmware"'
+  '';
+}
