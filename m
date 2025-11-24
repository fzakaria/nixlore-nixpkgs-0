From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] fetchurl: make netrcPhase overridable via <pkgs>.overrideAttrs
Date: Mon, 24 Nov 2025 06:02:33 +0000
Message-ID: <464474.patch.10dee50797fa@nixpkgs.nixlore.dev>
In-Reply-To: <464474@nixpkgs.nixlore.dev>
References: <464474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464474/commits/10dee50797fa39a4e4231b73c83ff01277ad0528
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 1d55a0ba1a5a..03021b630181 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -290,7 +290,7 @@ lib.extendMkDerivation {
             || hash_.outputHash == lib.fakeSha256
             || hash_.outputHash == lib.fakeSha512
             || hash_.outputHash == lib.fakeHash
-            || netrcPhase != null
+            || finalAttrs.netrcPhase != null
           )
         then
           "${cacert}/etc/ssl/certs/ca-bundle.crt"
@@ -324,6 +324,7 @@ lib.extendMkDerivation {
         downloadToTemp
         executable
         mirrorsFile
+        netrcPhase
         postFetch
         recursiveHash
         showURLs
@@ -336,11 +337,11 @@ lib.extendMkDerivation {
       inherit preferLocalBuild;
 
       postHook =
-        if netrcPhase == null then
+        if finalAttrs.netrcPhase == null then
           null
         else
           ''
-            ${netrcPhase}
+            ${finalAttrs.netrcPhase}
             curlOpts="$curlOpts --netrc-file $PWD/netrc"
           '';
 
