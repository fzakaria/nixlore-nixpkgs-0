From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] retroarch-bare: use structuredAttrs instead of passAsFile
Date: Mon, 23 Mar 2026 16:17:16 +0000
Message-ID: <502702.patch.cbcfde61a49e@nixpkgs.nixlore.dev>
In-Reply-To: <502702@nixpkgs.nixlore.dev>
References: <502702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502702/commits/cbcfde61a49e5503175b8190955826dde9b554c3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retroarch-bare/wrapper.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/retroarch-bare/wrapper.nix b/pkgs/by-name/re/retroarch-bare/wrapper.nix
index 04aacb962e86..526930006bb8 100644
--- a/pkgs/by-name/re/retroarch-bare/wrapper.nix
+++ b/pkgs/by-name/re/retroarch-bare/wrapper.nix
@@ -14,10 +14,10 @@ let
     runCommand "declarative-retroarch.cfg"
       {
         value = lib.concatStringsSep "\n" (lib.mapAttrsToList (n: v: "${n} = \"${v}\"") settings);
-        passAsFile = [ "value" ];
+        __structuredAttrs = true;
       }
       ''
-        cp "$valuePath" "$out"
+        printf "%s" "$value" > "$out"
       '';
 
   # All cores should be located in the same path after symlinkJoin,
