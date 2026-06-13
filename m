From: "Sergey Makarov" <12733495+SeTSeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] emacs.pkgs.jabber: build with OMEMO support
Date: Sat, 13 Jun 2026 22:17:50 +0000
Message-ID: <531487.patch.8f6347076c7c@nixpkgs.nixlore.dev>
In-Reply-To: <531487@nixpkgs.nixlore.dev>
References: <531487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531487/commits/8f6347076c7c82e43eb7fc4fbac4df0d897054a2
X-GitHub-Login: SeTSeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Emacs-jabber requires a third-party picomemo library for OMEMO support.
It is not strictly required for package to function, but it is needed for E2EE chats.

Co-authored-by: Lin Jian <me@linj.tech>
Signed-off-by: Sergey Makarov <12733495+SeTSeR@users.noreply.github.com>
---
 .../elisp-packages/nongnu-common-overrides.nix  | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/nongnu-common-overrides.nix b/pkgs/applications/editors/emacs/elisp-packages/nongnu-common-overrides.nix
index 06c66787c3f1..5c71f117ea75 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/nongnu-common-overrides.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/nongnu-common-overrides.nix
@@ -20,5 +20,22 @@ in
       yasnippet
     ]
   );
+
+  # requires optional dependency for OMEMO support.
+  jabber = super.jabber.overrideAttrs (old: {
+    buildInputs = old.buildInputs ++ [ pkgs.mbedtls ];
+    nativeBuildInputs = old.nativeBuildInputs ++ [ pkgs.pkg-config ];
+
+    # We need to run this in postInstall for package directory to become available
+    postInstall =
+      (old.postInstall or "")
+      + "\n"
+      + ''
+        pushd $out/share/emacs/site-lisp/elpa/jabber-*/src
+        make CC=$CC
+        rm -r $out/share/emacs/site-lisp/elpa/jabber-*/src
+        popd
+      '';
+  });
   # keep-sorted end
 }
