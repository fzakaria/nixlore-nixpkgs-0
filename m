From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tests.fetchurl.header: fix since httpbin.org is down
Date: Thu, 05 Nov 2026 23:09:29 +0000
Message-ID: <583813.patch.d10a5e6fa015@nixpkgs.nixlore.dev>
In-Reply-To: <583813@nixpkgs.nixlore.dev>
References: <583813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583813/commits/d10a5e6fa01577a6c5f9432aefef253ff9555103
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/tests.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchurl/tests.nix b/pkgs/build-support/fetchurl/tests.nix
index cd959a417153..91b5638f5f05 100644
--- a/pkgs/build-support/fetchurl/tests.nix
+++ b/pkgs/build-support/fetchurl/tests.nix
@@ -106,14 +106,14 @@ in
       headerValue = "Test '\" <- These are some quotes";
     in
     testers.invalidateFetcherByDrvHash fetchurl {
-      url = "https://httpbin.org/headers";
+      url = "https://httpbin.dev/headers";
       sha256 = builtins.hashString "sha256" (headerValue + "\n");
       curlOptsList = [
         "-H"
         "Hello: ${headerValue}"
       ];
       postFetch = ''
-        ${jq}/bin/jq -r '.headers.Hello' $out | ${moreutils}/bin/sponge $out
+        ${jq}/bin/jq -r '.headers.Hello.[0]' $out | ${moreutils}/bin/sponge $out
       '';
     };
 
