From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubyPackages.certified: use cacert bundle instead of vendored CA file
Date: Fri, 23 Oct 2026 01:13:24 +0000
Message-ID: <577602.patch.bcdd04f98bd8@nixpkgs.nixlore.dev>
In-Reply-To: <577602@nixpkgs.nixlore.dev>
References: <577602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577602/commits/bcdd04f98bd845c5ab038c07ddc7605bcb7020a8
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/ruby-modules/gem-config/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 2851836b3ebd..b295555aeea7 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -59,6 +59,7 @@
   pcre2,
   gecode_3,
   curl,
+  cacert,
   libsodium,
   snappy,
   libossp_uuid,
@@ -200,6 +201,14 @@ in
     ];
   };
 
+  certified = attrs: {
+    postInstall = ''
+      installPath=$(cat $out/nix-support/gem-meta/install-path)
+      rm $installPath/certs/ca-bundle.crt
+      ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $installPath/certs/ca-bundle.crt
+    '';
+  };
+
   charlock_holmes = attrs: {
     buildInputs = [
       which
