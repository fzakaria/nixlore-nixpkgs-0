From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "k3s: fix build reproducibility"
Date: Thu, 30 Apr 2026 13:50:37 +0000
Message-ID: <515075.patch.554d31a873b8@nixpkgs.nixlore.dev>
In-Reply-To: <515075@nixpkgs.nixlore.dev>
References: <515075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515075/commits/554d31a873b8822ff8f5d0d6499725cf242cb340
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit b318b8a30a64d6e90c60fde4fe9c91cb515f9e40.

The change introduced by this commit is merged upstream (k3s) and available in
all recent releases.
---
 pkgs/applications/networking/cluster/k3s/builder.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
index cd24ce5ba03c..c6c5f758dfc8 100644
--- a/pkgs/applications/networking/cluster/k3s/builder.nix
+++ b/pkgs/applications/networking/cluster/k3s/builder.nix
@@ -393,10 +393,6 @@ buildGoModule (finalAttrs: {
       --replace-fail '"$LDFLAGS $STATIC" -o' \
                 '"$LDFLAGS" -o'
 
-    # Ensure the embedded tarball is reproducible: sort file order and clamp timestamps
-    substituteInPlace scripts/package-cli \
-      --replace-fail 'tar cvf' 'tar c --sort=name --mtime=@0 -vf'
-
     # Add the -e flag to process "errornous" packages. We need to modify this because the upstream
     # build-time version detection doesn't work with a vendor directory.
     substituteInPlace scripts/version.sh \
