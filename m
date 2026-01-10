From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dhex: fix build for gcc>=15
Date: Sat, 10 Jan 2026 10:48:42 +0000
Message-ID: <478694.patch.6946bc8c994a@nixpkgs.nixlore.dev>
In-Reply-To: <478694@nixpkgs.nixlore.dev>
References: <478694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478694/commits/6946bc8c994abb5d5a4bb8e80e635f1364f3e2b9
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has been notified by email about the required change, and were
positive, but I think we should patch it ourself in the meantime.
---
 pkgs/by-name/dh/dhex/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/dh/dhex/package.nix b/pkgs/by-name/dh/dhex/package.nix
index 80cafbb765a2..845541bafbfe 100644
--- a/pkgs/by-name/dh/dhex/package.nix
+++ b/pkgs/by-name/dh/dhex/package.nix
@@ -14,6 +14,11 @@ stdenv.mkDerivation rec {
     sha256 = "06y4lrp29f2fh303ijk1xhspa1d4x4dm6hnyw3dd8szi3k6hnwsj";
   };
 
+  postPatch = ''
+    # Fix build for gcc>=15
+    substituteInPlace ./output.h --replace-fail 'void initcolors();' 'void initcolors(tOutput*);'
+  '';
+
   buildInputs = [ ncurses ];
 
   installPhase = ''
