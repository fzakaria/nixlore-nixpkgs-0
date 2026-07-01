From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib/minfeatures: clarify why minimum version will never advance
Date: Wed, 01 Jul 2026 03:58:23 +0000
Message-ID: <537279.patch.18d54ee87a5f@nixpkgs.nixlore.dev>
In-Reply-To: <537279@nixpkgs.nixlore.dev>
References: <537279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537279/commits/18d54ee87a5f1865f1c9976fa15e6439c82cb205
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/minfeatures.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/lib/minfeatures.nix b/lib/minfeatures.nix
index da804a854942..06cd55cc244d 100644
--- a/lib/minfeatures.nix
+++ b/lib/minfeatures.nix
@@ -6,6 +6,9 @@ let
     }
     {
       description = "`builtins.nixVersion` reports at least 2.18";
+      # Note: This can never be updated, because Lix will always
+      # report 2.18 despite supporting newer features. (Hence the need
+      # for a feature-based minimum.)
       condition = builtins ? nixVersion && builtins.compareVersions "2.18" builtins.nixVersion != 1;
     }
   ];
