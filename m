From: "proitheus" <me@mail.proitheus.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sox_ng: add nix-update-script for auto update
Date: Sun, 18 Oct 2026 11:41:13 +0000
Message-ID: <575577.patch.4c4b69a70176@nixpkgs.nixlore.dev>
In-Reply-To: <575577@nixpkgs.nixlore.dev>
References: <575577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575577/commits/4c4b69a70176d6e2cdc8a6b57f2436e3600206df
X-GitHub-Login: proItheus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sox_ng/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/so/sox_ng/package.nix b/pkgs/by-name/so/sox_ng/package.nix
index 82c43d53bd4e..09f96d606f91 100644
--- a/pkgs/by-name/so/sox_ng/package.nix
+++ b/pkgs/by-name/so/sox_ng/package.nix
@@ -44,6 +44,7 @@
   twolame,
   enableWavpack ? true,
   wavpack,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -104,6 +105,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Another Swiss Army Knife of sound processing utilities";
     homepage = "https://codeberg.org/sox_ng/sox_ng";
