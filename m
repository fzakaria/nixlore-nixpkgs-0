From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] python3Packages.torchaudio: pass custom stdenv to buildPythonApplication with an override
Date: Mon, 05 Jan 2026 20:40:31 +0000
Message-ID: <477273.patch.ed1270813bae@nixpkgs.nixlore.dev>
In-Reply-To: <477273@nixpkgs.nixlore.dev>
References: <477273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477273/commits/ed1270813baeab9b7389be4eafe53e1aedd65d86
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing `stdenv` directly to `buildPythonPackage` or `buildPythonApplication`
is deprecated with `oldestSupportedRelease = 2511`.

(cherry picked from commit 6a673c97295baeb2a08aa0f1291e258d354df293)
---
 pkgs/development/python-modules/torchaudio/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/torchaudio/default.nix b/pkgs/development/python-modules/torchaudio/default.nix
index 1b22d4efdf59..afea38e2ab98 100644
--- a/pkgs/development/python-modules/torchaudio/default.nix
+++ b/pkgs/development/python-modules/torchaudio/default.nix
@@ -74,14 +74,13 @@ let
     else
       throw "No GPU targets specified"
   );
+  stdenv = torch.stdenv;
 in
-buildPythonPackage rec {
+buildPythonPackage.override { inherit stdenv; } rec {
   pname = "torchaudio";
   version = "2.9.1";
   pyproject = true;
 
-  stdenv = torch.stdenv;
-
   src = fetchFromGitHub {
     owner = "pytorch";
     repo = "audio";
