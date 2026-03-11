From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/lib/make-options-doc: use structuredAttrs instead of passAsFile
Date: Wed, 11 Mar 2026 16:15:59 +0000
Message-ID: <498932.patch.3ccf62efdcf7@nixpkgs.nixlore.dev>
In-Reply-To: <498932@nixpkgs.nixlore.dev>
References: <498932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498932/commits/3ccf62efdcf71932087cb54aa213165d8311c3a7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-options-doc/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
index d92d18957a94..0547ac2980e8 100644
--- a/nixos/lib/make-options-doc/default.nix
+++ b/nixos/lib/make-options-doc/default.nix
@@ -214,13 +214,15 @@ rec {
           pkgs.brotli
           pkgs.python3
         ];
-        passAsFile = [ "options" ];
         options = builtins.unsafeDiscardStringContext (builtins.toJSON optionsNix);
         # merge with an empty set if baseOptionsJSON is null to run markdown
         # processing on the input options
         baseJSON = if baseOptionsJSON == null then builtins.toFile "base.json" "{}" else baseOptionsJSON;
+        __structuredAttrs = true;
       }
       ''
+          optionsPath=$TMPDIR/options
+          printf "%s" "$options" > "$optionsPath"
           # Export list of options in different format.
           dst=$out/share/doc/nixos
           mkdir -p $dst
