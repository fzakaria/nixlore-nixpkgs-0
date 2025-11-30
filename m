From: "Tony Wasserka" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] processing: symlink uppercase executable name to lowercase
Date: Sun, 30 Nov 2025 16:22:33 +0000
Message-ID: <466611.patch.65cc689085e0@nixpkgs.nixlore.dev>
In-Reply-To: <466611@nixpkgs.nixlore.dev>
References: <466611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466611/commits/65cc689085e0841a2e5583b4db31f23afd7eb003
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream changed the executable name to uppercase. Creating a symlink
with the old name prevents breaking existing scripts.
---
 pkgs/by-name/pr/processing/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pr/processing/package.nix b/pkgs/by-name/pr/processing/package.nix
index 086a7b1db3d2..8c46e511ba13 100644
--- a/pkgs/by-name/pr/processing/package.nix
+++ b/pkgs/by-name/pr/processing/package.nix
@@ -176,6 +176,10 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  postFixup = ''
+    ln -s $out/bin/Processing $out/bin/processing
+  '';
+
   meta = {
     description = "Language and IDE for electronic arts";
     homepage = "https://processing.org";
