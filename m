From: "DaRacci" <me@racci.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.universal-pidff: add broken build targets
Date: Mon, 09 Feb 2026 03:09:31 +0000
Message-ID: <488572.patch.561dbd321cbe@nixpkgs.nixlore.dev>
In-Reply-To: <488572@nixpkgs.nixlore.dev>
References: <488572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488572/commits/561dbd321cbe4a4c2497d5dbe6db958c476c7931
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/universal-pidff/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/universal-pidff/default.nix b/pkgs/os-specific/linux/universal-pidff/default.nix
index e84f603596cd..42cb1ad635c4 100644
--- a/pkgs/os-specific/linux/universal-pidff/default.nix
+++ b/pkgs/os-specific/linux/universal-pidff/default.nix
@@ -44,7 +44,8 @@ stdenv.mkDerivation rec {
     ];
     platforms = lib.platforms.linux;
 
-    # Broken due to missing linux/minmax.h
-    broken = kernel.kernelOlder "5.10";
+    # Broken < 5.10 due to missing linux/minmax.h
+    # Broken < 5.18 because C11 required
+    broken = kernel.kernelOlder "5.18";
   };
 }
