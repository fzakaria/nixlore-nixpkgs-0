From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pdfcpu: small quoting improvements to installCheckPhase
Date: Tue, 30 Jun 2026 04:15:27 +0000
Message-ID: <536888.patch.22e233c10d71@nixpkgs.nixlore.dev>
In-Reply-To: <536888@nixpkgs.nixlore.dev>
References: <536888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536888/commits/22e233c10d719762654b10bbc7b547eec00352d1
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfcpu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdfcpu/package.nix b/pkgs/by-name/pd/pdfcpu/package.nix
index 1b7500e5d4f8..7ee8dbb9966e 100644
--- a/pkgs/by-name/pd/pdfcpu/package.nix
+++ b/pkgs/by-name/pd/pdfcpu/package.nix
@@ -77,9 +77,9 @@ buildGoModule (finalAttrs: {
       if stdenv.hostPlatform.isDarwin then "Library/Application Support" else ".config"
     }"/pdfcpu
     versionOutput="$($out/bin/pdfcpu version)"
-    for part in ${finalAttrs.version} $(cut -c1-8 COMMIT) $(cat SOURCE_DATE); do
+    for part in ${finalAttrs.version} "$(cut -c1-8 COMMIT)" "$(cat SOURCE_DATE)"; do
       if [[ ! "$versionOutput" =~ "$part" ]]; then
-          echo version output did not contain expected part $part . Output was:
+          echo version output did not contain expected part \"$part\" . Output was:
           echo "$versionOutput"
           exit 3
       fi
