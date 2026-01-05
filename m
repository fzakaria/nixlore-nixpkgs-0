From: "Joachim Ernst" <joachim.ernst@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opendmarc: fix build with gcc15
Date: Mon, 05 Jan 2026 13:16:58 +0000
Message-ID: <477147.patch.c1a66a62e244@nixpkgs.nixlore.dev>
In-Reply-To: <477147@nixpkgs.nixlore.dev>
References: <477147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477147/commits/c1a66a62e2440d1161a2969f68f57722fbb9458e
X-GitHub-Login: helsinki-Jo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opendmarc/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/op/opendmarc/package.nix b/pkgs/by-name/op/opendmarc/package.nix
index 815abcd88711..34bafbc67d8b 100644
--- a/pkgs/by-name/op/opendmarc/package.nix
+++ b/pkgs/by-name/op/opendmarc/package.nix
@@ -27,6 +27,11 @@ stdenv.mkDerivation rec {
     "doc"
   ];
 
+  env.NIX_CFLAGS_COMPILE = toString [
+    # gcc15 build failure
+    "-std=gnu17"
+  ];
+
   buildInputs = [ perl ];
   nativeBuildInputs = [
     autoreconfHook
