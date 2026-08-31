From: "Jens Getreu" <getreu@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-render-docs: mention documentation.nixos.checkRedirects in redirect error
Date: Mon, 31 Aug 2026 04:45:08 +0000
Message-ID: <558242.patch.caa3f148d89d@nixpkgs.nixlore.dev>
In-Reply-To: <558242@nixpkgs.nixlore.dev>
References: <558242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558242/commits/caa3f148d89d6ac5dd16c20afd22eefa692037e8
X-GitHub-Login: getreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The redirect check is reachable from an ordinary NixOS configuration: an
out-of-tree module setting `meta.doc` contributes an identifier that
nixos/doc/manual/redirects.json cannot list, so nixos-manual-html fails and
nixos-rebuild stops.

Every remedy the error message offers assumes the reader is inside a nixpkgs
checkout, so a user who hits this has no way to reach the option that resolves
it. Point at documentation.nixos.checkRedirects, added in #412731 for exactly
this case.
---
 .../nixos-render-docs/src/nixos_render_docs/redirects.py   | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
index e8ddfee895ef..aea142301646 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
@@ -76,6 +76,13 @@ This can happen when an identifier was added, renamed, or removed.
         $ nix-shell doc
         NixOS:
         $ nix-shell nixos/doc/manual
+
+    NOTE: Building a NixOS configuration rather than working on nixpkgs itself?
+        An out-of-tree module that sets `meta.doc` contributes identifiers that
+        nixos/doc/manual/redirects.json cannot list. Skip this check with the
+        NixOS option:
+
+            documentation.nixos.checkRedirects = false;
 """)
         error_messages.append("NOTE: If your build passes locally and you see this message in CI, you probably need a rebase.")
         return "\n".join(error_messages)
