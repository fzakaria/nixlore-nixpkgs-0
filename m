From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freecad: add cpe
Date: Sun, 27 Sep 2026 10:55:16 +0000
Message-ID: <567429.patch.ef0c36db1cd8@nixpkgs.nixlore.dev>
In-Reply-To: <567429@nixpkgs.nixlore.dev>
References: <567429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567429/commits/ef0c36db1cd8027e54a635ddfae39bfcf31b1810
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freecad/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index fd82870893dc..b27991389cf3 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -215,6 +215,8 @@ freecad-utils.makeCustomizable (
       ];
       platforms = lib.platforms.linux;
       mainProgram = "freecad";
+      # repology claims `freecadweb` as vendor, but newer CVEs (e.g. CVE-2026-73235) are listed with freecad/freecad
+      identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "freecad" finalAttrs.version;
     };
   })
 )
