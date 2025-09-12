From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] pkgs/top-level/metrics.nix: log out the statistics using jq with a header
Date: Fri, 12 Sep 2025 21:11:03 +0000
Message-ID: <442477.patch.b9519e2c0af7@nixpkgs.nixlore.dev>
In-Reply-To: <442477@nixpkgs.nixlore.dev>
References: <442477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442477/commits/b9519e2c0af72fe953c48cfa8e941d558219cfa2
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/metrics.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/metrics.nix b/pkgs/top-level/metrics.nix
index ba5de46f40ad..6bd2be765950 100644
--- a/pkgs/top-level/metrics.nix
+++ b/pkgs/top-level/metrics.nix
@@ -56,9 +56,11 @@ stdenvNoCC.mkDerivation {
       esac
 
       # Show the Nix statistics and the `time` statistics.
-      cat "$nix_stats"
+      echo "Nix statistics for $@"
+      jq . "$nix_stats"
       echo
-      cat "$time_stats"
+      echo "Time statistics for $@"
+      jq . "$time_stats"
       echo
 
       cpuTime="$(jq '.cpuTime' < "$nix_stats")"
