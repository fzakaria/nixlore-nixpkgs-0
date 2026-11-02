From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starpls: enable structuredAttrs
Date: Mon, 02 Nov 2026 23:19:34 +0000
Message-ID: <582460.patch.f803269c58c3@nixpkgs.nixlore.dev>
In-Reply-To: <582460@nixpkgs.nixlore.dev>
References: <582460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582460/commits/f803269c58c3e77865bd760ada7e13e34039bb9b
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/starpls/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/starpls/package.nix b/pkgs/by-name/st/starpls/package.nix
index ff3f456153a2..d877e5b64580 100644
--- a/pkgs/by-name/st/starpls/package.nix
+++ b/pkgs/by-name/st/starpls/package.nix
@@ -9,6 +9,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "starpls";
   version = "0.1.22";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "withered-magic";
     repo = "starpls";
@@ -20,7 +22,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   # Only build the starpls language server, not the xtask build helper, which
   # would otherwise leak into $out/bin.
-  cargoBuildFlags = [ "-p starpls" ];
+  cargoBuildFlags = [ "--package=starpls" ];
 
   nativeBuildInputs = [
     protobuf
