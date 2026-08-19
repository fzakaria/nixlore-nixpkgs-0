From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers/update-ruby-packages: format with treefmt config
Date: Wed, 19 Aug 2026 23:15:03 +0000
Message-ID: <554512.patch.f63d20c57d2d@nixpkgs.nixlore.dev>
In-Reply-To: <554512@nixpkgs.nixlore.dev>
References: <554512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554512/commits/f63d20c57d2df4560b31ce3ad2b8a3bdff98e1b1
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/update-ruby-packages | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/maintainers/scripts/update-ruby-packages b/maintainers/scripts/update-ruby-packages
index b1de427029cd..5513a22ae3c8 100755
--- a/maintainers/scripts/update-ruby-packages
+++ b/maintainers/scripts/update-ruby-packages
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p bundler bundix nixfmt
+#!nix-shell -i bash -E 'with import ../.. {}; mkShell { packages = [ bash bundler bundix (import ../../ci {}).fmt.pkg ]; }'
 # shellcheck shell=bash
 
 set -euf -o pipefail
@@ -20,7 +20,7 @@ rm -f gemset.nix Gemfile.lock
 # platform from where it was executed.
 BUNDLE_FORCE_RUBY_PLATFORM=1 bundle lock
 bundix
-nixfmt gemset.nix
+treefmt --no-cache gemset.nix
 
 # Run checks against the update.
 if ! \
