From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fetchFromGitHub: adopt fetchgit's postCheckout
Date: Mon, 01 Dec 2025 05:56:58 +0000
Message-ID: <466743.patch.a964305b5183@nixpkgs.nixlore.dev>
In-Reply-To: <466743@nixpkgs.nixlore.dev>
References: <466743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466743/commits/a964305b51832d1b21367d822a095848b3101d85
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgithub/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index 4d45e3172145..dc9cbbb55bf4 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -87,8 +87,9 @@ decorate (
   }@args:
 
   assert
-    (tag == null) != (rev == null)
-    || throw "${functionName} requires one of either `rev` or `tag` to be provided (not both).";
+    tag != null
+    || rev != null
+    || throw "${functionName} requires at least one of `rev` or `tag` to be provided.";
 
   let
     useFetchZip = all (
