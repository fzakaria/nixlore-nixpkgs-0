From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/27] build-support/fetchradicle: remove assertMsg usage
Date: Tue, 26 May 2026 18:28:38 +0000
Message-ID: <524535.patch.46c15a75c862@nixpkgs.nixlore.dev>
In-Reply-To: <524535@nixpkgs.nixlore.dev>
References: <524535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524535/commits/46c15a75c8628b4eb02fe5b1920aa6d3a9805a7a
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchradicle/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/fetchradicle/default.nix b/pkgs/build-support/fetchradicle/default.nix
index a8102c382c02..2e0a4a35bff3 100644
--- a/pkgs/build-support/fetchradicle/default.nix
+++ b/pkgs/build-support/fetchradicle/default.nix
@@ -10,9 +10,9 @@ lib.makeOverridable (
     ...
   }@args:
 
-  assert lib.assertMsg (lib.xor (tag != null) (
-    rev != null
-  )) "fetchFromRadicle requires one of either `rev` or `tag` to be provided (not both).";
+  assert
+    lib.xor (tag != null) (rev != null)
+    || throw "fetchFromRadicle requires one of either `rev` or `tag` to be provided (not both).";
 
   let
     namespacePrefix = lib.optionalString (node != null) "refs/namespaces/${node}/";
