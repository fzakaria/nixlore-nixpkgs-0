From: "rafaelrc7" <contact@rafaelrc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gbforth: Add updateScript
Date: Thu, 09 Oct 2025 02:55:40 +0000
Message-ID: <450154.patch.4f6fda42f611@nixpkgs.nixlore.dev>
In-Reply-To: <450154@nixpkgs.nixlore.dev>
References: <450154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450154/commits/4f6fda42f611c20be3f0f1cd35a453eb277a3688
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gb/gbforth/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gb/gbforth/package.nix b/pkgs/by-name/gb/gbforth/package.nix
index 588ebc885418..924068150f2d 100644
--- a/pkgs/by-name/gb/gbforth/package.nix
+++ b/pkgs/by-name/gb/gbforth/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   makeWrapper,
   gforth,
+  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation {
@@ -40,6 +41,8 @@ stdenv.mkDerivation {
     runHook postInstallCheck
   '';
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = with lib; {
     homepage = "https://gbforth.org/";
     description = "Forth-based Game Boy development kit";
