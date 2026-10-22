From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {nixos/channel,make-tarball.nix}: compress nixexprs tarballs with zstd --ultra -22
Date: Thu, 22 Oct 2026 22:22:27 +0000
Message-ID: <577553.patch.e0d70cf1ea93@nixpkgs.nixlore.dev>
In-Reply-To: <577553@nixpkgs.nixlore.dev>
References: <577553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577553/commits/e0d70cf1ea930c52e45e427a640dbea775e59c2a
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This shrinks nixexprs.tar.zst by 8.5%.

Assisted-by: Claude Code:claude-opus-5-5
---
 nixos/lib/make-channel.nix      | 2 +-
 pkgs/top-level/make-tarball.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/make-channel.nix b/nixos/lib/make-channel.nix
index 098be3237dae..8ee9760a0321 100644
--- a/nixos/lib/make-channel.nix
+++ b/nixos/lib/make-channel.nix
@@ -55,7 +55,7 @@ pkgs.releaseTools.makeSourceTarball {
     tar \
       --create \
       --file="$out/tarballs/$releaseName.tar.zst" \
-      --use-compress-program="zstd -19 -T0" \
+      --use-compress-program="zstd --ultra -22 -T0" \
       --absolute-names \
       --owner=0 \
       --group=0 \
diff --git a/pkgs/top-level/make-tarball.nix b/pkgs/top-level/make-tarball.nix
index eeaea8a32f36..b00dc2f0cd67 100644
--- a/pkgs/top-level/make-tarball.nix
+++ b/pkgs/top-level/make-tarball.nix
@@ -86,7 +86,7 @@ pkgs.releaseTools.sourceTarball {
 
     tar \
       --create \
-      --use-compress-program="zstd -19 -T0" \
+      --use-compress-program="zstd --ultra -22 -T0" \
       --file=$out/tarballs/$releaseName.tar.zst \
       --absolute-names \
       --transform="s|^$src|$releaseName|g" \
