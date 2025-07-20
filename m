From: "sodiboo" <git@sodi.boo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] pass `--` to jsonkdl
Date: Sun, 20 Jul 2025 05:22:04 +0000
Message-ID: <426828.patch.ce64143ad798@nixpkgs.nixlore.dev>
In-Reply-To: <426828@nixpkgs.nixlore.dev>
References: <426828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426828/commits/ce64143ad798ca91895d9a63d037f7f7534853b3
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think technically our paths could never be invalid UTF-8 and they're
always absolute, so this is not strictly necessary, but jsonkdl 1.1.0
allows us to specify this, so we might as well.
---
 pkgs/pkgs-lib/formats.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index a53b22466a73..fd6a03013abe 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -1270,7 +1270,7 @@ optionalAttrs allowAliases aliases
               passAsFile = [ "value" ];
             }
             ''
-              jsonkdl --kdl-v${builtins.toString version} "$valuePath" "$out"
+              jsonkdl --kdl-v${builtins.toString version} -- "$valuePath" "$out"
             ''
         ) { };
     };
