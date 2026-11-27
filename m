From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mame: wrap `mame` only
Date: Fri, 27 Nov 2026 19:22:41 +0000
Message-ID: <594312.patch.48e344f7c107@nixpkgs.nixlore.dev>
In-Reply-To: <594312@nixpkgs.nixlore.dev>
References: <594312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594312/commits/48e344f7c1076a29631d65b3469ae6c3d92f9e2b
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mame/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ma/mame/package.nix b/pkgs/by-name/ma/mame/package.nix
index 0a9ee77cbe0c..bffc46c95d8d 100644
--- a/pkgs/by-name/ma/mame/package.nix
+++ b/pkgs/by-name/ma/mame/package.nix
@@ -193,6 +193,12 @@ stdenv.mkDerivation (finalAttrs: {
       runHook postInstall
     '';
 
+  dontWrapQtApps = true;
+
+  preFixup = ''
+    wrapQtApp $out/bin/mame
+  '';
+
   # man1 is the tools documentation, man6 is the emulator documentation
   # Need to be done in postFixup otherwise multi-output hook will move it back to $out
   postFixup = ''
