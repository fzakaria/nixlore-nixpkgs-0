From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] openbsd.getcap: add package
Date: Wed, 21 Oct 2026 21:48:08 +0000
Message-ID: <577039.patch.387d7dc80276@nixpkgs.nixlore.dev>
In-Reply-To: <577039@nixpkgs.nixlore.dev>
References: <577039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577039/commits/387d7dc802764ae38aa8f8c92acf92d1304314da
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the capability database lookup utility used by rc.subr.

Assisted-by: Codex (gpt-6.1-sol)
---
 pkgs/os-specific/bsd/openbsd/pkgs/getcap/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/getcap/package.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/getcap/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/getcap/package.nix
new file mode 100644
index 000000000000..3d1d63fbb1d0
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/getcap/package.nix
@@ -0,0 +1,10 @@
+{ lib, mkDerivation }:
+mkDerivation {
+  path = "usr.bin/getcap";
+  meta = {
+    description = "OpenBSD capability database lookup utility";
+    license = lib.licenses.isc;
+    mainProgram = "getcap";
+    platforms = lib.platforms.openbsd;
+  };
+}
