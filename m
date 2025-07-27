From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] umu-launcher: don't die with parent
Date: Sun, 27 Jul 2025 10:33:24 +0000
Message-ID: <428815.patch.3dcd2027b438@nixpkgs.nixlore.dev>
In-Reply-To: <428815@nixpkgs.nixlore.dev>
References: <428815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428815/commits/3dcd2027b438798ee2665b177f9f00070fdb74e5
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Boo Legendary.
---
 pkgs/by-name/um/umu-launcher/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/um/umu-launcher/package.nix b/pkgs/by-name/um/umu-launcher/package.nix
index a282d7d3e2ab..8c1c23d66d8e 100644
--- a/pkgs/by-name/um/umu-launcher/package.nix
+++ b/pkgs/by-name/um/umu-launcher/package.nix
@@ -32,6 +32,11 @@ buildFHSEnv {
   executableName = umu-launcher-unwrapped.meta.mainProgram;
   runScript = lib.getExe umu-launcher-unwrapped;
 
+  # Legendary spawns UMU, doesn't wait for it to exit,
+  # and immediately exits itself. This makes it so we can't
+  # die with parent, because parent is already dead.
+  dieWithParent = false;
+
   extraInstallCommands = ''
     ln -s ${umu-launcher-unwrapped}/lib $out/lib
     ln -s ${umu-launcher-unwrapped}/share $out/share
