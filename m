From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] fetchFromGitHub: inline revWithTag
Date: Tue, 17 Nov 2026 13:10:47 +0000
Message-ID: <589507.patch.d4597d529682@nixpkgs.nixlore.dev>
In-Reply-To: <589507@nixpkgs.nixlore.dev>
References: <589507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589507/commits/d4597d529682b1cbd3bba9dab01c3f5df3428cb5
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgithub/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index f035e245465c..b7ebdc901c6c 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -121,9 +121,6 @@ decorate (
     )
     // (
       if useFetchZip then
-        let
-          revWithTag = finalAttrs.rev;
-        in
         {
           # Use the API endpoint for private repos, as the archive URI doesn't
           # support access with GitHub's fine-grained access tokens.
@@ -133,14 +130,14 @@ decorate (
           url =
             if private then
               let
-                endpoint = "/repos/${finalAttrs.owner}/${finalAttrs.repo}/tarball/${revWithTag}";
+                endpoint = "/repos/${finalAttrs.owner}/${finalAttrs.repo}/tarball/${finalAttrs.rev}";
               in
               if githubBase == "github.com" then
                 "https://api.github.com${endpoint}"
               else
                 "https://${githubBase}/api/v3${endpoint}"
             else
-              "${baseUrl}/archive/${revWithTag}.tar.gz";
+              "${baseUrl}/archive/${finalAttrs.rev}.tar.gz";
           extension = "tar.gz";
           derivationArgs = {
             inherit
