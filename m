From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hadolint: drop released patch
Date: Thu, 18 Sep 2025 17:21:03 +0000
Message-ID: <444071.patch.1bcdcc34c9fb@nixpkgs.nixlore.dev>
In-Reply-To: <444071@nixpkgs.nixlore.dev>
References: <444071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444071/commits/1bcdcc34c9fbebc38eb2be69a25abd5bc1fe316d
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix    | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 251c8e156320..ed4de11ce5dc 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2345,20 +2345,9 @@ with haskellLib;
     doJailbreak
   ];
 
-  # Allow building with language-docker >= 13 (!); waiting for 2.13 release.
-  hadolint = doJailbreak (
-    appendPatches [
-      (pkgs.fetchpatch {
-        name = "hadolint-language-docker-12.patch";
-        url = "https://github.com/hadolint/hadolint/commit/593ccde5af13c9b960b3ea815c47ce028a2e8adc.patch";
-        sha256 = "07v5c1k8if72j04m017jpsf7gvc5kwyi1q3a532n0zhxqc7w1zjn";
-        includes = [
-          "**/DL3011.hs"
-          "**/DL3011Spec.hs"
-        ];
-      })
-    ] super.hadolint
-  );
+  # 2025-09-18: ilist >=0.3.1 && <0.4, optparse-applicative >=0.19.0 && <0.20
+  # https://github.com/hadolint/hadolint/issues/1127
+  hadolint = doJailbreak super.hadolint;
 
   # Too strict lower bounds on (test) deps
   # https://github.com/phadej/puresat/issues/6
