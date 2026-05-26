From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/27] build-support/substitute: remove assertMsg usage
Date: Tue, 26 May 2026 18:28:46 +0000
Message-ID: <524535.patch.71f0042cfd9b@nixpkgs.nixlore.dev>
In-Reply-To: <524535@nixpkgs.nixlore.dev>
References: <524535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524535/commits/71f0042cfd9ba844d92c720b7c295aeaae19f2b7
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/substitute/substitute.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/substitute/substitute.nix b/pkgs/build-support/substitute/substitute.nix
index ef8571e6beeb..431a97c9b1ba 100644
--- a/pkgs/build-support/substitute/substitute.nix
+++ b/pkgs/build-support/substitute/substitute.nix
@@ -54,8 +54,9 @@ optionalDeprecationWarning stdenvNoCC.mkDerivation (
   // args
   // lib.optionalAttrs (args ? substitutions) {
     substitutions =
-      assert lib.assertMsg (lib.isList args.substitutions)
-        ''pkgs.substitute: For "${name}", `substitutions` is passed, which is expected to be a list, but it's a ${builtins.typeOf args.substitutions} instead.'';
+      assert
+        lib.isList args.substitutions
+        || throw ''pkgs.substitute: For "${name}", `substitutions` is passed, which is expected to be a list, but it's a ${builtins.typeOf args.substitutions} instead.'';
       lib.escapeShellArgs args.substitutions;
   }
 )
