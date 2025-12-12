From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/victorialogs: allow mincore syscall
Date: Fri, 12 Dec 2025 20:14:46 +0000
Message-ID: <470233.patch.143119205b0d@nixpkgs.nixlore.dev>
In-Reply-To: <470233@nixpkgs.nixlore.dev>
References: <470233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470233/commits/143119205b0d04a255d83607bc17869db1003518
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/victorialogs.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/databases/victorialogs.nix b/nixos/modules/services/databases/victorialogs.nix
index f9af9b89eed2..59c8d5c0390e 100644
--- a/nixos/modules/services/databases/victorialogs.nix
+++ b/nixos/modules/services/databases/victorialogs.nix
@@ -144,6 +144,7 @@ in
         SystemCallFilter = [
           "@system-service"
           "~@privileged"
+          "mincore"
         ];
       };
 
