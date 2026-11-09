From: "Steven Sorial" <stevenmagdy92@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rubyPackages.nap: only replace vendored CA file before 1.2.0
Date: Mon, 09 Nov 2026 14:38:00 +0000
Message-ID: <585503.patch.8f3c7c38c43b@nixpkgs.nixlore.dev>
In-Reply-To: <585503@nixpkgs.nixlore.dev>
References: <585503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585503/commits/8f3c7c38c43bb7c73936a5af8e19f38c88c9a25e
X-GitHub-Login: StevenSorial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nap 1.2.0 no longer ships support/cacert.pem and uses the system CA
store, so the postInstall fails with rm: cannot remove ... cacert.pem.

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../ruby-modules/gem-config/default.nix         | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index df915aac506f..8c074b0f64c0 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -804,13 +804,16 @@ in
     ];
   };
 
-  nap = attrs: {
-    postInstall = ''
-      installPath=$(cat $out/nix-support/gem-meta/install-path)
-      rm $installPath/support/cacert.pem
-      ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $installPath/support/cacert.pem
-    '';
-  };
+  # nap 1.2.0 dropped its bundled cacert.pem and uses the system CA store
+  nap =
+    attrs:
+    lib.optionalAttrs (lib.versionOlder attrs.version "1.2.0") {
+      postInstall = ''
+        installPath=$(cat $out/nix-support/gem-meta/install-path)
+        rm $installPath/support/cacert.pem
+        ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $installPath/support/cacert.pem
+      '';
+    };
 
   ncursesw = attrs: {
     buildInputs = [ ncurses ];
