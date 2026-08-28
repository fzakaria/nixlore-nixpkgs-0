From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] db{4,5,6}: enable strictDeps
Date: Fri, 28 Aug 2026 09:39:54 +0000
Message-ID: <557330.patch.191d65e9b08c@nixpkgs.nixlore.dev>
In-Reply-To: <557330@nixpkgs.nixlore.dev>
References: <557330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557330/commits/191d65e9b08c650b35e21d3d4700fcce6e48e205
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/db/generic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/db/generic.nix b/pkgs/development/libraries/db/generic.nix
index 25dc5785f6e0..b9867a030a80 100644
--- a/pkgs/development/libraries/db/generic.nix
+++ b/pkgs/development/libraries/db/generic.nix
@@ -31,6 +31,8 @@ stdenv.mkDerivation (
     # which causes configure checks to work incorrectly with clang 16.
     nativeBuildInputs = lib.optionals stdenv.cc.isClang [ autoconf269 ] ++ [ autoreconfHook ];
 
+    strictDeps = true;
+
     patches = [
       (fetchpatch {
         name = "gcc15.patch";
