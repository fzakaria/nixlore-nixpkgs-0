From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/23] python3Packages.i2c-tools: disable updateScript
Date: Wed, 18 Nov 2026 17:49:00 +0000
Message-ID: <590011.patch.77f92e126d82@nixpkgs.nixlore.dev>
In-Reply-To: <590011@nixpkgs.nixlore.dev>
References: <590011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590011/commits/77f92e126d82d658c56174ee696ab4f2bb508f53
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version and src come from i2c-tools, so the default nix-update script on this package fails and cannot update it. It is updated with i2c-tools. No derivation changes.

Assisted-by: Claude Code
---
 pkgs/development/python-modules/i2c-tools/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/i2c-tools/default.nix b/pkgs/development/python-modules/i2c-tools/default.nix
index 2563da9b3181..5fed5e7bd971 100644
--- a/pkgs/development/python-modules/i2c-tools/default.nix
+++ b/pkgs/development/python-modules/i2c-tools/default.nix
@@ -13,6 +13,9 @@ buildPythonPackage {
 
   preConfigure = "cd py-smbus";
 
+  # The version and src come from i2c-tools, nix-update on this package cannot update them
+  passthru.updateScript = null;
+
   meta = {
     inherit (i2c-tools.meta) homepage platforms;
 
