From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] make-derivation: avoid zipAttrsWith if the other attrset is empty
Date: Fri, 28 Aug 2026 20:54:30 +0000
Message-ID: <557507.patch.554a40546c6f@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/554a40546c6ff570f60d9be185e96ed480ed0389
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 9dc2f08494c8..81addf197fd6 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -879,10 +879,14 @@ let
                   inherit name;
                   value =
                     let
-                      raw = zipAttrsWith (_: concatLists) [
-                        attrsOutputChecks
-                        (makeOutputChecks (attrs.outputChecks.${name} or { }))
-                      ];
+                      raw =
+                        if attrs ? outputChecks.${name} then
+                          zipAttrsWith (_: concatLists) [
+                            attrsOutputChecks
+                            (makeOutputChecks attrs.outputChecks.${name})
+                          ]
+                        else
+                          attrsOutputChecks;
                     in
                     # separateDebugInfo = true will put all sorts of files in
                     # the debug output which could carry references, but
