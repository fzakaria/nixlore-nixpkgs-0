From: "Valentin Gagarin" <valentin@gagarin.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brscan4: pass SANE backend names through
Date: Fri, 04 Dec 2026 01:08:34 +0000
Message-ID: <597289.patch.6bfe1af75717@nixpkgs.nixlore.dev>
In-Reply-To: <597289@nixpkgs.nixlore.dev>
References: <597289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597289/commits/6bfe1af757173b8bc099c01089832009cfde836e
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise NixOS configurations enabling `hardware.sane.brscan4` fail to evaluate.
---
 pkgs/by-name/br/brscan4/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/br/brscan4/package.nix b/pkgs/by-name/br/brscan4/package.nix
index 009232d7b969..15f8fc2bca39 100644
--- a/pkgs/by-name/br/brscan4/package.nix
+++ b/pkgs/by-name/br/brscan4/package.nix
@@ -96,6 +96,8 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.saneBackendNames = [ "brother4" ];
+
   dontStrip = true;
   dontPatchELF = true;
 
