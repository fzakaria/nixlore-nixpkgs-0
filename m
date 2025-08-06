From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-render-docs: Improve redirects hint
Date: Wed, 06 Aug 2025 13:03:27 +0000
Message-ID: <431457.patch.6d9be8e91b7f@nixpkgs.nixlore.dev>
In-Reply-To: <431457@nixpkgs.nixlore.dev>
References: <431457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431457/commits/6d9be8e91b7f443c64466ff2d44c5564b388015f
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixos-render-docs/src/nixos_render_docs/redirects.py  | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
index a9e082c4c370..5669b0aa27b4 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
@@ -59,6 +59,8 @@ This can happen when an identifier was added, renamed, or removed.
 
     Added new content?
         $ redirects add-content ❬identifier❭ ❬path❭
+    often:
+        $ redirects add-content ❬identifier❭ index.html
 
     Moved existing content to a different output path?
         $ redirects move-content ❬identifier❭ ❬path❭
@@ -69,7 +71,11 @@ This can happen when an identifier was added, renamed, or removed.
     Removed content? Redirect to alternatives or relevant release notes.
         $ redirects remove-and-redirect ❬identifier❭ ❬target-identifier❭
 
-    NOTE: Run `nix-shell doc` or `nix-shell nixos/doc/manual` to make this command available.
+    NOTE: Run the right nix-shell to make this command available.
+        Nixpkgs:
+        $ nix-shell doc
+        NixOS:
+        $ nix-shell nixos/doc/manual
 """)
         error_messages.append("NOTE: If your build passes locally and you see this message in CI, you probably need a rebase.")
         return "\n".join(error_messages)
