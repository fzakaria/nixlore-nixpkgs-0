From: "Nova Hahn" <mail@novahahn.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rimsort: add update script
Date: Wed, 01 Oct 2025 13:31:38 +0000
Message-ID: <447734.patch.67b6dc833209@nixpkgs.nixlore.dev>
In-Reply-To: <447734@nixpkgs.nixlore.dev>
References: <447734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447734/commits/67b6dc8332093f6bf87b3fd9ac603df11149ae67
X-GitHub-Login: novahahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rimsort/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ri/rimsort/package.nix b/pkgs/by-name/ri/rimsort/package.nix
index 43e844b9560b..8df1f6b4978b 100644
--- a/pkgs/by-name/ri/rimsort/package.nix
+++ b/pkgs/by-name/ri/rimsort/package.nix
@@ -12,6 +12,8 @@
   todds,
 
   steam,
+
+  nix-update-script,
 }:
 let
   pname = "rimsort";
@@ -50,6 +52,7 @@ in
 stdenv.mkDerivation {
   inherit pname;
   inherit version;
+  inherit src; # Required for nix-update
 
   unpackPhase = ''
     runHook preUnpack
@@ -160,6 +163,8 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Open source mod manager for the video game RimWorld";
     homepage = "https://github.com/RimSort/RimSort";
