From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hellwal: add passthru nix-update-script
Date: Fri, 23 Oct 2026 15:18:50 +0000
Message-ID: <577916.patch.8ac44fdf6f16@nixpkgs.nixlore.dev>
In-Reply-To: <577916@nixpkgs.nixlore.dev>
References: <577916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577916/commits/8ac44fdf6f167174fcec75501878398699b089b0
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hellwal/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/he/hellwal/package.nix b/pkgs/by-name/he/hellwal/package.nix
index 28bf5bf729a1..695504e2c846 100644
--- a/pkgs/by-name/he/hellwal/package.nix
+++ b/pkgs/by-name/he/hellwal/package.nix
@@ -3,6 +3,7 @@
   lib,
   fetchFromGitHub,
   makeWrapper,
+  nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "hellwal";
@@ -19,6 +20,9 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/share/docs/hellwal
     cp -r templates themes $out/share/docs/hellwal
   '';
+  passthru = {
+    updateScript = nix-update-script { };
+  };
   meta = {
     homepage = "https://github.com/danihek/hellwal";
     description = "Fast, extensible color palette generator";
