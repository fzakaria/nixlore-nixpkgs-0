From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitweb: set pname and version, modernize, update
Date: Wed, 11 Feb 2026 20:45:28 +0000
Message-ID: <489530.patch.1e6877c95f6b@nixpkgs.nixlore.dev>
In-Reply-To: <489530@nixpkgs.nixlore.dev>
References: <489530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489530/commits/1e6877c95f6b481cabd658d8d676bf8d9bba494f
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitweb/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitweb/package.nix b/pkgs/by-name/gi/gitweb/package.nix
index 03faec14bb63..1fe1b6560df8 100644
--- a/pkgs/by-name/gi/gitweb/package.nix
+++ b/pkgs/by-name/gi/gitweb/package.nix
@@ -10,18 +10,19 @@ let
   gitwebThemeSrc = fetchFromGitHub {
     owner = "kogakure";
     repo = "gitweb-theme";
-    rev = "049b88e664a359f8ec25dc6f531b7e2aa60dd1a2";
+    rev = "d4cc1792f10dac16dbeee06d7e0902715e4fa51a";
     postFetch = ''
       mkdir -p "$TMPDIR/gitwebTheme"
       mv "$out"/* "$TMPDIR/gitwebTheme/"
       mkdir "$out/static"
       mv "$TMPDIR/gitwebTheme"/* "$out/static/"
     '';
-    sha256 = "17hypq6jvhy6zhh26lp3nyi52npfd5wy5752k6sq0shk4na2acqi";
+    hash = "sha256-+e8ZP8hVGWQsXgyWUd/rF9+GRHNHJLFpOr5nsNIieyo";
   };
 in
 buildEnv {
-  name = "gitweb-${lib.getVersion git}";
+  inherit (git) version;
+  pname = "gitweb";
 
   ignoreCollisions = true;
   paths = lib.optional gitwebTheme gitwebThemeSrc ++ [ "${git}/share/gitweb" ];
