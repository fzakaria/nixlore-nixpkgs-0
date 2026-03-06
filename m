From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/26] freebsd.freebsd_wordexp: init
Date: Fri, 06 Mar 2026 20:16:29 +0000
Message-ID: <497339.patch.9d28ad840d64@nixpkgs.nixlore.dev>
In-Reply-To: <497339@nixpkgs.nixlore.dev>
References: <497339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497339/commits/9d28ad840d6402b963cd946c078d24dfee55fc96
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wrapper script for a builtin

Co-Authored-By: Audrey Dutcher <audrey@rhelmot.io>
---
 pkgs/os-specific/bsd/freebsd/pkgs/freebsd_wordexp.nix | 9 +++++++++
 1 file changed, 9 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/freebsd_wordexp.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/freebsd_wordexp.nix b/pkgs/os-specific/bsd/freebsd/pkgs/freebsd_wordexp.nix
new file mode 100644
index 000000000000..d703b4ce3098
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/freebsd_wordexp.nix
@@ -0,0 +1,9 @@
+{
+  lib,
+  bin,
+  writeScriptBin,
+}:
+writeScriptBin "freebsd_wordexp" ''
+  #!${lib.getBin bin}/bin/sh
+  freebsd_wordexp "$@"
+''
