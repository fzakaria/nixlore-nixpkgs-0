From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] make-derivation: avoid removeAttrs if raw outputChecks are empty
Date: Fri, 28 Aug 2026 20:54:31 +0000
Message-ID: <557507.patch.c4b751751eb2@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/c4b751751eb2ceef0b34763fb477271d3d6c28e0
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 81addf197fd6..b63a0fd7f702 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -892,7 +892,7 @@ let
                     # the debug output which could carry references, but
                     # that's "normal". Notably it symlinks to the source.
                     # So disable reference checking for the debug output
-                    if separateDebugInfo' && name == "debug" then
+                    if raw != { } && separateDebugInfo' && name == "debug" then
                       removeAttrs raw referenceCheckingAttrsToRemove
                     else
                       raw;
