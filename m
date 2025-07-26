From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] umu-launcher: don't die with parent
Date: Sat, 26 Jul 2025 21:08:00 +0000
Message-ID: <428704.patch.de1f7d65f8f9@nixpkgs.nixlore.dev>
In-Reply-To: <428704@nixpkgs.nixlore.dev>
References: <428704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428704/commits/de1f7d65f8f9a0162c6b7ae70282674d11aee6ab
X-GitHub-Login: aidalgol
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
