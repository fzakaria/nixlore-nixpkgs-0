From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/26] freebsd.devctl: init
Date: Fri, 06 Mar 2026 20:16:26 +0000
Message-ID: <497339.patch.78b96fe36dcc@nixpkgs.nixlore.dev>
In-Reply-To: <497339@nixpkgs.nixlore.dev>
References: <497339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497339/commits/78b96fe36dcc31400ae11458abaf30b754a5ac4c
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Audrey Dutcher <audrey@rhelmot.io>
---
 pkgs/os-specific/bsd/freebsd/pkgs/devctl.nix    | 13 +++++++++++++
 pkgs/os-specific/bsd/freebsd/pkgs/libdevctl.nix |  7 +++++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/devctl.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/libdevctl.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/devctl.nix b/pkgs/os-specific/bsd/freebsd/pkgs/devctl.nix
new file mode 100644
index 000000000000..6ca0858822b4
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/devctl.nix
@@ -0,0 +1,13 @@
+{
+  mkDerivation,
+  libdevctl,
+}:
+mkDerivation {
+  path = "usr.sbin/devctl";
+  outputs = [
+    "out"
+    "debug"
+  ];
+  buildInputs = [ libdevctl ];
+  meta.mainProgram = "devctl";
+}
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libdevctl.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libdevctl.nix
new file mode 100644
index 000000000000..7c36f9a20452
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libdevctl.nix
@@ -0,0 +1,7 @@
+{
+  mkDerivation,
+}:
+mkDerivation {
+  path = "lib/libdevctl";
+  alwaysKeepStatic = true;
+}
