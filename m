From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/27] build-support/fetchradiclepatch: remove assertMsg usage
Date: Tue, 26 May 2026 18:28:39 +0000
Message-ID: <524535.patch.23735fa051b8@nixpkgs.nixlore.dev>
In-Reply-To: <524535@nixpkgs.nixlore.dev>
References: <524535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524535/commits/23735fa051b8f2e8b6501a3f456e4dda126acd43
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchradiclepatch/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/fetchradiclepatch/default.nix b/pkgs/build-support/fetchradiclepatch/default.nix
index 22f9ea6c4817..7258d1557a41 100644
--- a/pkgs/build-support/fetchradiclepatch/default.nix
+++ b/pkgs/build-support/fetchradiclepatch/default.nix
@@ -12,9 +12,8 @@ lib.makeOverridable (
     ...
   }@args:
 
-  assert lib.assertMsg (
-    !args ? rev && !args ? tag
-  ) "fetchRadiclePatch does not accept `rev` or `tag` arguments.";
+  assert
+    (!args ? rev && !args ? tag) || throw "fetchRadiclePatch does not accept `rev` or `tag` arguments.";
 
   fetchFromRadicle (
     {
