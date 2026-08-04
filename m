From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] niks3: cleanup
Date: Tue, 04 Aug 2026 09:13:42 +0000
Message-ID: <549072.patch.5e5ebca7d22f@nixpkgs.nixlore.dev>
In-Reply-To: <549072@nixpkgs.nixlore.dev>
References: <549072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549072/commits/5e5ebca7d22f6df4f7fc0f88092c14982061eaf3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/niks3/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/niks3/package.nix b/pkgs/by-name/ni/niks3/package.nix
index 2e1c955df1dd..2cd085f223fa 100644
--- a/pkgs/by-name/ni/niks3/package.nix
+++ b/pkgs/by-name/ni/niks3/package.nix
@@ -4,11 +4,13 @@
   fetchFromGitHub,
   makeWrapper,
   nix,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "niks3";
   version = "1.8.0";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Mic92";
@@ -29,7 +31,6 @@ buildGoModule (finalAttrs: {
 
   ldflags = [
     "-s"
-    "-w"
   ];
 
   # The niks3 client shells out to `nix path-info` which differs between Nix and Lix; pinning Nix
@@ -38,10 +39,12 @@ buildGoModule (finalAttrs: {
     wrapProgram $out/bin/niks3 --prefix PATH : ${lib.makeBinPath [ nix ]}
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "S3-backed Nix binary cache with garbage collection";
     homepage = "https://github.com/Mic92/niks3";
-    changelog = "https://github.com/Mic92/niks3/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/Mic92/niks3/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       mic92
