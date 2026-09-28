From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ruby/gem-config: add readline-ext
Date: Mon, 28 Sep 2026 08:49:28 +0000
Message-ID: <567783.patch.ca7a0a35b9e1@nixpkgs.nixlore.dev>
In-Reply-To: <567783@nixpkgs.nixlore.dev>
References: <567783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567783/commits/ca7a0a35b9e1ce3bb60d4693832c2d027f6714df
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

readline-ext 0.2.0 ships a C extension whose extconf.rb aborts with "Neither readline nor libedit was found
(RuntimeError)" because no gem build input provides libreadline. evil-winrm 4.1 declares the gem for remote path
completion on Ruby 3.3 and newer and is its first consumer in Nixpkgs.

Validation: nix-build -A evil-winrm, nix-instantiate -A brakeman -A rubyPackages.nokogiri -A rubyPackages.rails
---
 pkgs/development/ruby-modules/gem-config/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 422c973fe2de..0800eb2cbd3d 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -39,6 +39,7 @@
   lasem,
   pkg-config,
   ncurses,
+  readline,
   xapian,
   gpgme,
   util-linux,
@@ -1118,6 +1119,10 @@ in
     '';
   };
 
+  readline-ext = attrs: {
+    buildInputs = [ readline ];
+  };
+
   taglib-ruby = attrs: {
     buildInputs = [ taglib ];
   };
