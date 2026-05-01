From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] iosevka: enable strictDeps
Date: Fri, 01 May 2026 15:43:25 +0000
Message-ID: <515510.patch.ad25e79e3b18@nixpkgs.nixlore.dev>
In-Reply-To: <515510@nixpkgs.nixlore.dev>
References: <515510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515510/commits/ad25e79e3b1809b8cecd9e082ae0b17244e68b82
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/iosevka/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/io/iosevka/package.nix b/pkgs/by-name/io/iosevka/package.nix
index 6c1cd6f931f2..210637386bb3 100644
--- a/pkgs/by-name/io/iosevka/package.nix
+++ b/pkgs/by-name/io/iosevka/package.nix
@@ -78,6 +78,8 @@ buildNpmPackage rec {
     cctools
   ];
 
+  strictDeps = true;
+
   buildPlan =
     if builtins.isAttrs privateBuildPlan then
       builtins.toJSON { buildPlans.${pname} = privateBuildPlan; }
