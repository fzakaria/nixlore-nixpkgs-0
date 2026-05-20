From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] lib.fetchers.withNormalizedHash: define hashSet before taking fetcher
Date: Wed, 20 May 2026 02:11:31 +0000
Message-ID: <522121.patch.25118b87ed05@nixpkgs.nixlore.dev>
In-Reply-To: <522121@nixpkgs.nixlore.dev>
References: <522121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522121/commits/25118b87ed055a0512dbba4d96b5d0100f0bd9bd
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fetchers.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/fetchers.nix b/lib/fetchers.nix
index e24f6c45d03d..36178ef7acf9 100644
--- a/lib/fetchers.nix
+++ b/lib/fetchers.nix
@@ -202,9 +202,11 @@ rec {
     {
       hashTypes ? defaultHashTypes,
     }:
-    fetcher:
     let
       inherit (commonH hashTypes) hashSet;
+    in
+    fetcher:
+    let
       fArgs = functionArgs fetcher;
 
       normalize = normalizeHash {
