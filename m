From: "Samuel Dionne-Riel" <samuel.dionne-riel@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maintainers/scripts/update-ruby-packages: Run nixfmt on the produced gemset
Date: Fri, 14 Nov 2025 16:55:24 +0000
Message-ID: <461637.patch.bc9474a9ee2d@nixpkgs.nixlore.dev>
In-Reply-To: <461637@nixpkgs.nixlore.dev>
References: <461637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461637/commits/bc9474a9ee2d63959ca1c746e30c1f981d533199
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ensures consistency with future repo-wide runs of the formatter.
---
 maintainers/scripts/update-ruby-packages | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/maintainers/scripts/update-ruby-packages b/maintainers/scripts/update-ruby-packages
index 60da1a1b5938..11e6144bbb9d 100755
--- a/maintainers/scripts/update-ruby-packages
+++ b/maintainers/scripts/update-ruby-packages
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p bundler bundix
+#!nix-shell -i bash -p bundler bundix nixfmt
 
 set -euf -o pipefail
 
@@ -11,6 +11,7 @@ set -euf -o pipefail
   # platform from where it was executed.
   BUNDLE_FORCE_RUBY_PLATFORM=1 bundle lock
   bundix
+  nixfmt gemset.nix
   mv gemset.nix ../../../top-level/ruby-packages.nix
   rm -f Gemfile.lock
 )
