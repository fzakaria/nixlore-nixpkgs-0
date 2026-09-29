From: "lennart" <lennart@cope.cool>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] rubyPackages.sass-embedded: create ARCHDIR before writing cli.rb
Date: Tue, 29 Sep 2026 13:43:22 +0000
Message-ID: <568263.patch.f13ac49a805e@nixpkgs.nixlore.dev>
In-Reply-To: <568263@nixpkgs.nixlore.dev>
References: <568263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568263/commits/f13ac49a805e05bc68ec17b86c08b6d4b2752c8f
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newer sass-embedded versions write cli.rb to $RUBYARCHDIR/sass. That
directory is only created by the Rakefile's dart-sass download task, and
our override removes that task's dependency so nothing gets fetched. As a
result, the cli.rb task fails with:

  Errno::ENOENT: No such file or directory @ rb_sysopen -
  .../sass-embedded-1.103.1/sass/cli.rb

Create ARCHDIR at the start of the cli.rb task.

Fixes the build of zammad 7.2.0, which pins sass-embedded 1.103.1.

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/development/ruby-modules/gem-config/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index ef8aa67d3503..2851836b3ebd 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -1083,6 +1083,8 @@ in
       substituteInPlace ext/sass/Rakefile \
         --replace \'dart-sass/sass\' \'${dart-sass}/bin/sass\' \
         --replace ' => %w[dart-sass]' ""
+
+      sed -i "/^file File.absolute_path('cli.rb', ARCHDIR)/a\\  mkdir_p ARCHDIR" ext/sass/Rakefile
     '';
   };
 
