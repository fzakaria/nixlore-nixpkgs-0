From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fetchFromGitHub: prevent user overwriting url and private arguments
Date: Mon, 27 Oct 2025 14:59:50 +0000
Message-ID: <456219.patch.745fc66702bf@nixpkgs.nixlore.dev>
In-Reply-To: <456219@nixpkgs.nixlore.dev>
References: <456219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456219/commits/745fc66702bfe112e26e683603cef855dc010c3a
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgithub/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index dfe210f32c41..4a99305d0abb 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -112,7 +112,8 @@ lib.makeOverridable (
     revWithTag = if tag != null then "refs/tags/${tag}" else rev;
 
     fetcherArgs =
-      (
+      passthruAttrs
+      // (
         if useFetchGit then
           {
             inherit
@@ -152,7 +153,6 @@ lib.makeOverridable (
           }
       )
       // privateAttrs
-      // passthruAttrs
       // {
         inherit name;
       };
