From: "Nikolas Garofil" <nikolas@garofil.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] byobu: Fixes issue 131353 (automatic launch-failure)
Date: Wed, 24 Dec 2025 15:42:29 +0000
Message-ID: <473879.patch.0af420290b26@nixpkgs.nixlore.dev>
In-Reply-To: <473879@nixpkgs.nixlore.dev>
References: <473879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473879/commits/0af420290b26575a8cddbd428bb2e01474f5443b
X-GitHub-Login: ngaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
