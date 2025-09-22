From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lixPackageSets.*.nix-update: support 1.13.0+
Date: Mon, 22 Sep 2025 19:08:40 +0000
Message-ID: <445306.patch.f0fec8fb4963@nixpkgs.nixlore.dev>
In-Reply-To: <445306@nixpkgs.nixlore.dev>
References: <445306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445306/commits/f0fec8fb4963668e89148326bc612ff1f401f4e6
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breakage introduced by https://github.com/Mic92/nix-update/pull/433.

Change-Id: I9a2c6f0809809c67856d752bd1af702bbe9ff7e5
Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 pkgs/tools/package-management/lix/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index 1bfcb7ffd1ca..31e7b1fe22ce 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -129,10 +129,19 @@ let
             inherit (self) nix-eval-jobs;
           };
 
-          nix-update = nix-update.override {
+          nix-update = (nix-update.override {
             nix = self.lix;
             inherit (self) nixpkgs-review;
-          };
+          }).overrideAttrs (old: {
+            # https://github.com/Mic92/nix-update/pull/433
+            # nix-update matches a whitespace or a colon
+            # but the colon always occur just after the `got` term.
+            # Therefore, there's no need to match a whitespace.
+            postPatch = (old.postPatch or "") + lib.optionalString (lib.versionAtLeast "1.13.0" nix-update.version) ''
+              substituteInPlace nix_update/dependency_hashes.py \
+                --replace-fail "got(:|\s)" "got:"
+            '';
+          });
         };
     };
 
