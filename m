From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] openbsd.stat: add package
Date: Wed, 21 Oct 2026 21:48:07 +0000
Message-ID: <577039.patch.88ebe2a4b53f@nixpkgs.nixlore.dev>
In-Reply-To: <577039@nixpkgs.nixlore.dev>
References: <577039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577039/commits/88ebe2a4b53f7a253efeef2bed278d20a5c582c5
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the BSD stat utility used by OpenBSD rc scripts.

Assisted-by: Codex (gpt-6.1-sol)
---
 pkgs/os-specific/bsd/openbsd/pkgs/stat/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/stat/package.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/stat/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/stat/package.nix
new file mode 100644
index 000000000000..be5dc37f8acf
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/stat/package.nix
@@ -0,0 +1,10 @@
+{ lib, mkDerivation }:
+mkDerivation {
+  path = "usr.bin/stat";
+  meta = {
+    description = "OpenBSD file status utility";
+    license = lib.licenses.bsd2;
+    mainProgram = "stat";
+    platforms = lib.platforms.openbsd;
+  };
+}
