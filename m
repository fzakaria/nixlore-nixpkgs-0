From: "Jon Hermansen" <jon@jh86.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k3s: fix build reproducibility
Date: Mon, 23 Mar 2026 01:38:28 +0000
Message-ID: <502374.patch.b318b8a30a64@nixpkgs.nixlore.dev>
In-Reply-To: <502374@nixpkgs.nixlore.dev>
References: <502374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502374/commits/b318b8a30a64d6e90c60fde4fe9c91cb515f9e40
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream build script's tar produces non-deterministic output due to
filesystem file ordering and build-time timestamps. Add --sort=name and
--mtime=@0 to make the embedded data tarball reproducible.

Fixes #430225
---
 pkgs/applications/networking/cluster/k3s/builder.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
index c6c5f758dfc8..cd24ce5ba03c 100644
--- a/pkgs/applications/networking/cluster/k3s/builder.nix
+++ b/pkgs/applications/networking/cluster/k3s/builder.nix
@@ -393,6 +393,10 @@ buildGoModule (finalAttrs: {
       --replace-fail '"$LDFLAGS $STATIC" -o' \
                 '"$LDFLAGS" -o'
 
+    # Ensure the embedded tarball is reproducible: sort file order and clamp timestamps
+    substituteInPlace scripts/package-cli \
+      --replace-fail 'tar cvf' 'tar c --sort=name --mtime=@0 -vf'
+
     # Add the -e flag to process "errornous" packages. We need to modify this because the upstream
     # build-time version detection doesn't work with a vendor directory.
     substituteInPlace scripts/version.sh \
