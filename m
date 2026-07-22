From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] splice: turn newScope into a callable set
Date: Wed, 22 Jul 2026 12:27:05 +0000
Message-ID: <544532.patch.6c7c927d4603@nixpkgs.nixlore.dev>
In-Reply-To: <544532@nixpkgs.nixlore.dev>
References: <544532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544532/commits/6c7c927d4603ceea156dbe1778e66e9daaf2ac2d
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/splice.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
index 49f786a2670a..b59132a8933e 100644
--- a/pkgs/top-level/splice.nix
+++ b/pkgs/top-level/splice.nix
@@ -123,7 +123,10 @@ in
 
   callPackages = lib.callPackagesWith pkgsForCall;
 
-  newScope = extra: lib.callPackageWith (pkgsForCall // extra);
+  # `newScope = extra: ...` but as a callable set that could be spliced
+  newScope = {
+    __functor = _: extra: lib.callPackageWith (pkgsForCall // extra);
+  };
 
   pkgs = if actuallySplice then splicedPackages // { recurseForDerivations = false; } else pkgs;
 
