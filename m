From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] openbsd.getcap: add package
Date: Wed, 21 Oct 2026 21:27:46 +0000
Message-ID: <577026.patch.7f1eaeb4c720@nixpkgs.nixlore.dev>
In-Reply-To: <577026@nixpkgs.nixlore.dev>
References: <577026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577026/commits/7f1eaeb4c720c565c19702f35f594b37b24d411c
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the capability database lookup utility used by rc.subr.

Assisted-by: Codex (gpt-6.1-sol)
---
 pkgs/os-specific/bsd/openbsd/pkgs/getcap/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/getcap/package.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/getcap/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/getcap/package.nix
new file mode 100644
index 000000000000..6670d10262d8
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/getcap/package.nix
@@ -0,0 +1,11 @@
+{ lib, mkDerivation }:
+mkDerivation {
+  path = "usr.bin/getcap";
+  meta = {
+    description = "OpenBSD capability database lookup utility";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ iamanaws ];
+    mainProgram = "getcap";
+    platforms = lib.platforms.openbsd;
+  };
+}
