From: "George Shammas" <george@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/27] fstar: keep a single output
Date: Sun, 27 Sep 2026 09:38:17 +0000
Message-ID: <567406.patch.1fd338a8528b@nixpkgs.nixlore.dev>
In-Reply-To: <567406@nixpkgs.nixlore.dev>
References: <567406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567406/commits/1fd338a8528b5a0f19ff1d12c02c025d31729a66
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The custom installPhase installs everything into $out, so keep a single
output when buildDunePackage starts splitting outputs by default.

Assisted-by: Claude Code (Claude Opus 5.5)
Co-Authored-By: AI-George AI-Shammas <ai-georgyo@shamm.as>
---
 pkgs/by-name/fs/fstar/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fs/fstar/package.nix b/pkgs/by-name/fs/fstar/package.nix
index 5b8612c0bec1..8ef2ef8f6347 100644
--- a/pkgs/by-name/fs/fstar/package.nix
+++ b/pkgs/by-name/fs/fstar/package.nix
@@ -21,6 +21,9 @@ ocamlPackages.buildDunePackage (finalAttrs: {
   pname = "fstar";
   version = "2026.03.24";
 
+  # The custom installPhase installs everything into $out.
+  outputs = [ "out" ];
+
   src = fetchFromGitHub {
     owner = "FStarLang";
     repo = "FStar";
