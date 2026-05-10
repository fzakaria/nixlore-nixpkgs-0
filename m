From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] stdenv/mkDerivation: only run zipAttrsWith if we have to
Date: Sun, 10 May 2026 18:28:36 +0000
Message-ID: <518790.patch.ce35986f7fa8@nixpkgs.nixlore.dev>
In-Reply-To: <518790@nixpkgs.nixlore.dev>
References: <518790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518790/commits/ce35986f7fa8035359a32b2c3350f875a3ad5c15
X-GitHub-Login: Ansh-Sonkusare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If attrs.outputChecks.${name} is undefined, we'd be performing an
unnecessary no-op.
---
 pkgs/stdenv/generic/make-derivation.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 7f0b8c2809ad..caa2e412af6e 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -784,10 +784,14 @@ let
                 inherit name;
                 value =
                   let
-                    raw = zipAttrsWith (_: concatLists) [
-                      attrsOutputChecksFiltered
-                      (makeOutputChecks attrs.outputChecks.${name} or { })
-                    ];
+                    raw =
+                      if attrs ? outputChecks.${name} then
+                        zipAttrsWith (_: concatLists) [
+                          attrsOutputChecksFiltered
+                          (makeOutputChecks attrs.outputChecks.${name})
+                        ]
+                      else
+                        attrsOutputChecksFiltered;
                   in
                   # separateDebugInfo = true will put all sorts of files in
                   # the debug output which could carry references, but
