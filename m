From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] openbsd.stat: add package
Date: Wed, 21 Oct 2026 21:27:45 +0000
Message-ID: <577026.patch.2e155686d6d4@nixpkgs.nixlore.dev>
In-Reply-To: <577026@nixpkgs.nixlore.dev>
References: <577026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577026/commits/2e155686d6d4923643b0c4c709b95fe49ffc8c52
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the BSD stat utility used by OpenBSD rc scripts.

Assisted-by: Codex (gpt-6.1-sol)
---
 pkgs/os-specific/bsd/openbsd/pkgs/stat/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/stat/package.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/stat/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/stat/package.nix
new file mode 100644
index 000000000000..8030b87387a1
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/stat/package.nix
@@ -0,0 +1,11 @@
+{ lib, mkDerivation }:
+mkDerivation {
+  path = "usr.bin/stat";
+  meta = {
+    description = "OpenBSD file status utility";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ iamanaws ];
+    mainProgram = "stat";
+    platforms = lib.platforms.openbsd;
+  };
+}
