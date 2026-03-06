From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/26] freebsd.service: init
Date: Fri, 06 Mar 2026 20:16:33 +0000
Message-ID: <497339.patch.e0935d9adca1@nixpkgs.nixlore.dev>
In-Reply-To: <497339@nixpkgs.nixlore.dev>
References: <497339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497339/commits/e0935d9adca1860326a75f0a17147444dc9191a3
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Audrey Dutcher <audrey@rhelmot.io>
---
 pkgs/os-specific/bsd/freebsd/pkgs/service.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/service.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/service.nix b/pkgs/os-specific/bsd/freebsd/pkgs/service.nix
new file mode 100644
index 000000000000..8524c6c40d23
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/service.nix
@@ -0,0 +1,11 @@
+{
+  lib,
+  mkDerivation,
+  env,
+}:
+mkDerivation {
+  path = "usr.sbin/service";
+  postPatch = ''
+    substituteInPlace usr.sbin/service/service.sh --replace-fail /usr/bin/env ${lib.getExe env}
+  '';
+}
