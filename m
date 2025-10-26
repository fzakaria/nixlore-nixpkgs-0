From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] splice.nix: add pkgs.callPackageWithArgSelectors
Date: Sun, 26 Oct 2025 11:52:51 +0000
Message-ID: <455805.patch.4251cffa049c@nixpkgs.nixlore.dev>
In-Reply-To: <455805@nixpkgs.nixlore.dev>
References: <455805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455805/commits/4251cffa049c4a7c5a799a6f648dac101b9d1e1f
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/splice.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
index 66721e3bee56..0ba3adda9572 100644
--- a/pkgs/top-level/splice.nix
+++ b/pkgs/top-level/splice.nix
@@ -138,6 +138,8 @@ in
 
   callPackages = lib.callPackagesWith pkgsForCall;
 
+  callPackageWithArgSelectors = lib.makeCallPackageWithArgSelectors pkgs.callPackage;
+
   newScope = extra: lib.callPackageWith (pkgsForCall // extra);
 
   pkgs = if actuallySplice then splicedPackages // { recurseForDerivations = false; } else pkgs;
