From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutter: set sourceProvenance
Date: Sat, 06 Sep 2025 14:45:50 +0000
Message-ID: <440682.patch.aea5e85af8cb@nixpkgs.nixlore.dev>
In-Reply-To: <440682@nixpkgs.nixlore.dev>
References: <440682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440682/commits/aea5e85af8cb9fcd8a78b1fe1a2e341d7fe8da95
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/flutter.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
index 328be87053e8..02c9661030da 100644
--- a/pkgs/development/compilers/flutter/flutter.nix
+++ b/pkgs/development/compilers/flutter/flutter.nix
@@ -198,6 +198,9 @@ let
       '';
       homepage = "https://flutter.dev";
       license = lib.licenses.bsd3;
+      sourceProvenance =
+        with lib.sourceTypes;
+        if useNixpkgsEngine then [ fromSource ] else [ binaryNativeCode ];
       platforms = [
         "x86_64-linux"
         "aarch64-linux"
