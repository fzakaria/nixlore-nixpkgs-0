From: "Lucas Wagler" <lucas@rubletrucks.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] passage: restore PASSAGE_AGE functionality
Date: Fri, 20 Nov 2026 19:47:05 +0000
Message-ID: <590979.patch.b3a63254dce4@nixpkgs.nixlore.dev>
In-Reply-To: <590979@nixpkgs.nixlore.dev>
References: <590979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590979/commits/b3a63254dce47222c050e9601219b7ab8b85a7d1
X-GitHub-Login: LucasWagler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restore the PASSAGE_AGE environment variable for overriding the `age`
executable, while still retaining the Nix package-level override
capability.
---
 pkgs/by-name/pa/passage/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/passage/package.nix b/pkgs/by-name/pa/passage/package.nix
index 57db5a8dce61..72f556375c96 100644
--- a/pkgs/by-name/pa/passage/package.nix
+++ b/pkgs/by-name/pa/passage/package.nix
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
   # Using $0 is bad, it causes --help to mention ".passage-wrapped".
   postInstall = ''
     substituteInPlace $out/bin/passage \
-              --replace-fail 'AGE="''${PASSAGE_AGE:-age}"' 'AGE=${lib.getExe age}' \
+              --replace-fail 'AGE="''${PASSAGE_AGE:-age}"' 'AGE=''${PASSAGE_AGE:-${lib.getExe age}}' \
               --replace-fail 'PROGRAM="''${0##*/}"' 'PROGRAM=passage'
     wrapProgram $out/bin/passage --prefix PATH : $extraPath --argv0 $pname
   '';
