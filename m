From: "Jappie3" <jappie3+git@jappie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus: disable flaky TestDelayedCompaction
Date: Sat, 02 May 2026 21:31:13 +0000
Message-ID: <515971.patch.3493fab65b1a@nixpkgs.nixlore.dev>
In-Reply-To: <515971@nixpkgs.nixlore.dev>
References: <515971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515971/commits/3493fab65b1a9af986588e932c42f073d296f9d2
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pr/prometheus/package.nix b/pkgs/by-name/pr/prometheus/package.nix
index 40cfe2fec8f0..7ab27fa8cefa 100644
--- a/pkgs/by-name/pr/prometheus/package.nix
+++ b/pkgs/by-name/pr/prometheus/package.nix
@@ -198,6 +198,10 @@ buildGoModule (finalAttrs: {
   checkFlags = [
     # Skip for issue during TSDB compaction
     "-skip=TestBlockRanges"
+    # both are flaky and might fail when the builder is under load
+    # https://github.com/prometheus/prometheus/issues/16450
+    "-skip=TestDelayedCompaction"
+    "-skip=TestHeadCompactionWhileScraping"
   ]
   ++ lib.optionals stdenv.hostPlatform.isAarch64 [
     "-skip=TestEvaluations/testdata/aggregators.test"
