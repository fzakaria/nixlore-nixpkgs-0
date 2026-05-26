From: "Luminar Leaf" <80571430+LuminarLeaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] helvum: add nix-update-script
Date: Tue, 26 May 2026 12:16:41 +0000
Message-ID: <524423.patch.6d1f0e0e7397@nixpkgs.nixlore.dev>
In-Reply-To: <524423@nixpkgs.nixlore.dev>
References: <524423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524423/commits/6d1f0e0e7397d8bd41faa93e424d74ed3bf46302
X-GitHub-Login: LuminarLeaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Luminar Leaf <80571430+LuminarLeaf@users.noreply.github.com>
---
 pkgs/by-name/he/helvum/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/he/helvum/package.nix b/pkgs/by-name/he/helvum/package.nix
index b282d26ea748..d171c3c4e9a5 100644
--- a/pkgs/by-name/he/helvum/package.nix
+++ b/pkgs/by-name/he/helvum/package.nix
@@ -14,6 +14,7 @@
   rustc,
   stdenv,
   wrapGAppsHook4,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -52,6 +53,8 @@ stdenv.mkDerivation rec {
     pipewire
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "GTK patchbay for pipewire";
     homepage = "https://gitlab.freedesktop.org/pipewire/helvum";
