From: "George Shammas" <george@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/27] cerberus: keep a single output
Date: Sun, 27 Sep 2026 09:38:16 +0000
Message-ID: <567406.patch.96c6801498f6@nixpkgs.nixlore.dev>
In-Reply-To: <567406@nixpkgs.nixlore.dev>
References: <567406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567406/commits/96c6801498f65035eef55a4a9f5282ba60bb0b40
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The custom installPhase installs everything into $out, so keep a single
output when buildDunePackage starts splitting outputs by default.

Assisted-by: Claude Code (Claude Opus 5.5)
Co-Authored-By: AI-George AI-Shammas <ai-georgyo@shamm.as>
---
 pkgs/by-name/ce/cerberus/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ce/cerberus/package.nix b/pkgs/by-name/ce/cerberus/package.nix
index 30c336a6f779..12a703b7063a 100644
--- a/pkgs/by-name/ce/cerberus/package.nix
+++ b/pkgs/by-name/ce/cerberus/package.nix
@@ -39,6 +39,9 @@ ocamlPackages.buildDunePackage (finalAttrs: {
 
   minimalOCamlVersion = "4.12";
 
+  # The custom installPhase installs everything into $out.
+  outputs = [ "out" ];
+
   depsBuildBuild = [
     ocamlPackages.menhir
     ocamlPackages.lem
