From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/23] python3Packages.qemu: disable updateScript
Date: Wed, 18 Nov 2026 17:48:59 +0000
Message-ID: <590011.patch.ba572f95ed3d@nixpkgs.nixlore.dev>
In-Reply-To: <590011@nixpkgs.nixlore.dev>
References: <590011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590011/commits/ba572f95ed3de442b9283386718c2a0f00a1adbb
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version and src come from qemu, so the default nix-update script on this package fails and cannot update it. It is updated with qemu. No derivation changes.

Assisted-by: Claude Code
---
 pkgs/development/python-modules/qemu/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/qemu/default.nix b/pkgs/development/python-modules/qemu/default.nix
index 0b05055b31e6..5ac98309c76f 100644
--- a/pkgs/development/python-modules/qemu/default.nix
+++ b/pkgs/development/python-modules/qemu/default.nix
@@ -48,6 +48,9 @@ buildPythonPackage {
     ''
   );
 
+  # The version and src come from qemu, nix-update on this package cannot update them
+  passthru.updateScript = null;
+
   meta = {
     homepage = "https://www.qemu.org/";
     description = "Python tooling used by the QEMU project to build, configure, and test QEMU";
