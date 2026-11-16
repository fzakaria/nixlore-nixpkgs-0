From: "Nader Hajlaoui" <hajlaoui.nader@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wla-dx: add changelog and install check
Date: Mon, 16 Nov 2026 15:46:57 +0000
Message-ID: <589068.patch.ec4b74627785@nixpkgs.nixlore.dev>
In-Reply-To: <589068@nixpkgs.nixlore.dev>
References: <589068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589068/commits/ec4b746277857ccf025f26907545ae8f342ec737
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-fable-5-2)
---
 pkgs/by-name/wl/wla-dx/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/wl/wla-dx/package.nix b/pkgs/by-name/wl/wla-dx/package.nix
index 8cc51f3c5f45..841ab84aec73 100644
--- a/pkgs/by-name/wl/wla-dx/package.nix
+++ b/pkgs/by-name/wl/wla-dx/package.nix
@@ -27,8 +27,22 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
+  doInstallCheck = true;
+
+  # Each assembler prints its banner, including the version, when run without arguments
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    for asm in $out/bin/wla-*; do
+      $asm | grep -F "${finalAttrs.version}"
+    done
+
+    runHook postInstallCheck
+  '';
+
   meta = {
     homepage = "https://www.villehelin.com/wla.html";
+    changelog = "https://github.com/vhelin/wla-dx/releases/tag/v${finalAttrs.version}";
     description = "Yet Another GB-Z80/Z80/6502/65C02/6510/65816/HUC6280/SPC-700 Multi Platform Cross Assembler Package";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ naderhaj ];
