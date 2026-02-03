From: "Nikolas Garofil" <nikolas@garofil.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] byobu: Fixes issue 131353 (automatic launch-failure)
Date: Tue, 03 Feb 2026 15:25:05 +0000
Message-ID: <486586.patch.18bbdb29b7c7@nixpkgs.nixlore.dev>
In-Reply-To: <486586@nixpkgs.nixlore.dev>
References: <486586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486586/commits/18bbdb29b7c7a7c1324f0430321de343db377221
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0af420290b26575a8cddbd428bb2e01474f5443b)
---
 pkgs/by-name/by/byobu/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/by/byobu/package.nix b/pkgs/by-name/by/byobu/package.nix
index df1b769f2b7d..95db27a77ca8 100644
--- a/pkgs/by-name/by/byobu/package.nix
+++ b/pkgs/by-name/by/byobu/package.nix
@@ -69,6 +69,13 @@ stdenv.mkDerivation (finalAttrs: {
       # scripts points to the filename and byobu matches against this to know
       # which backend to start with
       bname="$(basename $file)"
+
+      # Don't wrap byobu-launch to fix failing automatic byobu launches
+      # See: https://github.com/NixOS/nixpkgs/issues/131353
+      if [ $bname == "byobu-launch" ]; then
+        continue
+      fi
+
       mv "$file" "$out/bin/.$bname"
       makeWrapper "$out/bin/.$bname" "$out/bin/$bname" \
         --argv0 $bname \
