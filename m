From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.sipsimple: fix build with gcc15
Date: Mon, 05 Jan 2026 13:50:15 +0000
Message-ID: <477157.patch.9ead68152a17@nixpkgs.nixlore.dev>
In-Reply-To: <477157@nixpkgs.nixlore.dev>
References: <477157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477157/commits/9ead68152a1782f34fde25bd310b0920fd249ccd
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sipsimple/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sipsimple/default.nix b/pkgs/development/python-modules/sipsimple/default.nix
index abd560d70175..2b879db6eeed 100644
--- a/pkgs/development/python-modules/sipsimple/default.nix
+++ b/pkgs/development/python-modules/sipsimple/default.nix
@@ -49,7 +49,11 @@ let
         owner = "wernerd";
         repo = "ZRTPCPP";
         inherit rev;
-        hash = "sha256-kJlGPVA+yfn7fuRjXU0p234VcZBAf1MU4gRKuPotfog=";
+        hash = "sha256-pGng1Y9N51nGBpiZbn2NTx4t2NGg4qkmbghTscJVhIA=";
+        postFetch = ''
+          # fix build with gcc15
+          sed -e '9i #include <cstdint>' -i $out/zrtp/EmojiBase32.cpp
+        '';
       };
     };
   };
