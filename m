From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] lib.fetchers: share default hash types between functions
Date: Wed, 20 May 2026 02:11:30 +0000
Message-ID: <522121.patch.35d9631df329@nixpkgs.nixlore.dev>
In-Reply-To: <522121@nixpkgs.nixlore.dev>
References: <522121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522121/commits/35d9631df3297b16ae9bfe4c61d437a7a736db34
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fetchers.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/lib/fetchers.nix b/lib/fetchers.nix
index d4ae5f7dd996..e24f6c45d03d 100644
--- a/lib/fetchers.nix
+++ b/lib/fetchers.nix
@@ -16,6 +16,8 @@ let
     sha512 = lib.fakeSha512;
   };
 
+  defaultHashTypes = [ "sha256" ];
+
   inherit (lib)
     concatMapStringsSep
     head
@@ -110,7 +112,7 @@ rec {
   */
   normalizeHash =
     {
-      hashTypes ? [ "sha256" ],
+      hashTypes ? defaultHashTypes,
       required ? true,
     }:
     let
@@ -198,7 +200,7 @@ rec {
   */
   withNormalizedHash =
     {
-      hashTypes ? [ "sha256" ],
+      hashTypes ? defaultHashTypes,
     }:
     fetcher:
     let
