From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] ruby: pass a string version to mkDerivation
Date: Tue, 11 Aug 2026 14:15:59 +0000
Message-ID: <551506.patch.c6d854c58d01@nixpkgs.nixlore.dev>
In-Reply-To: <551506@nixpkgs.nixlore.dev>
References: <551506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551506/commits/c6d854c58d0129a8bcdebebde2d1398d68521328
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`version` is a rich attribute set. `passthru.version` already exposes it as
`ruby.version`, and the derivation env recorded the `__toString` coercion of
it anyway, so passing the string changes nothing and lets stdenv require a
string `version`:

    nrFunctionCalls   isStringLike 3887653 -> isString 3885743   -1910

Unchanged: /nix/store/q2byxivpznmw2km0glj6qx5pfdfp9dm2-ruby-3.4.9.drv

Assisted-by: claude-code with claude-opus-5[1m]-high
---
 pkgs/development/interpreters/ruby/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 87565c7fb650..7aff4ef66d7b 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -122,7 +122,10 @@ let
         }:
         stdenv.mkDerivation (finalAttrs: {
           pname = "ruby";
-          inherit version;
+          # `version` is a rich attribute set; `passthru.version` below keeps it
+          # available as `ruby.version`, while the derivation itself takes the
+          # plain string it already coerced to.
+          version = toString version;
 
           src = fetchurl {
             url = "https://cache.ruby-lang.org/pub/ruby/${ver.majMin}/ruby-${ver}.tar.gz";
