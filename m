From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3.pkgs.scipy: convert passthru.datasetsHashes to base 64
Date: Tue, 06 Jan 2026 13:59:40 +0000
Message-ID: <477443.patch.4467948a3e7f@nixpkgs.nixlore.dev>
In-Reply-To: <477443@nixpkgs.nixlore.dev>
References: <477443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477443/commits/4467948a3e7f3aadfd60c3adc5248821b95eba9e
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scipy/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index 9428b38ca65c..daa6cadf603f 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -209,15 +209,15 @@ buildPythonPackage (finalAttrs: {
     #
     # To verify the hashes are correct.
     datasetsHashes = {
-      ascent = "1qjp35ncrniq9rhzb14icwwykqg2208hcssznn3hz27w39615kh3";
-      ecg = "1bwbjp43b7znnwha5hv6wiz3g0bhwrpqpi75s12zidxrbwvd62pj";
-      face = "11i8x29h80y7hhyqhil1fg8mxag5f827g33lhnsf44qk116hp2wx";
+      ascent = "sha256-A84STBr8iA+HtV9rBhEQ4uHpOWeRhPVhTjjazGwZV+I=";
+      ecg = "sha256-8grTNl+5t/hF0OXEi2/mcIE3fuRmw6Igt/afNciVi68=";
+      face = "sha256-nYsLTQgTE+K0hXSMdwRy5ale0XOBRog9hMcDBJPoKIY=";
     };
     datasets = lib.mapAttrs (
       d: hash:
       fetchurl {
         url = "https://raw.githubusercontent.com/scipy/dataset-${d}/main/${d}.dat";
-        sha256 = hash;
+        inherit hash;
       }
     ) finalAttrs.finalPackage.passthru.datasetsHashes;
     # Additional cross compilation related properties that scipy reads in scipy/meson.build
