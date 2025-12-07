From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/victoriametrics: allow mincore syscall
Date: Sun, 07 Dec 2025 19:47:50 +0000
Message-ID: <468763.patch.efca7ca9dc82@nixpkgs.nixlore.dev>
In-Reply-To: <468763@nixpkgs.nixlore.dev>
References: <468763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468763/commits/efca7ca9dc82b268c6773189a1fee25b6b6ed670
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/victoriametrics.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/databases/victoriametrics.nix b/nixos/modules/services/databases/victoriametrics.nix
index 53bb1ab59830..3ff94c3d4b96 100644
--- a/nixos/modules/services/databases/victoriametrics.nix
+++ b/nixos/modules/services/databases/victoriametrics.nix
@@ -229,6 +229,7 @@ in
         SystemCallFilter = [
           "@system-service"
           "~@privileged"
+          "mincore"
         ];
       };
 
