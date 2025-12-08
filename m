From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/victoriametrics: allow mincore syscall
Date: Mon, 08 Dec 2025 10:20:23 +0000
Message-ID: <468933.patch.f062bed82458@nixpkgs.nixlore.dev>
In-Reply-To: <468933@nixpkgs.nixlore.dev>
References: <468933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468933/commits/f062bed82458c26aa8a0835432cf418372274344
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit efca7ca9dc82b268c6773189a1fee25b6b6ed670)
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
 
