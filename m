From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treefmt.withConfig: prevent an empty path segment in PATH when `config.runtimeInputs` is empty
Date: Sat, 25 Jul 2026 11:06:24 +0000
Message-ID: <545570.patch.0b73a970af39@nixpkgs.nixlore.dev>
In-Reply-To: <545570@nixpkgs.nixlore.dev>
References: <545570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545570/commits/0b73a970af39521bd9be1465bbe28702de9c6f9c
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/treefmt/modules/wrapper.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/tr/treefmt/modules/wrapper.nix b/pkgs/by-name/tr/treefmt/modules/wrapper.nix
index b394912ce0b1..2d1a7b6d58c9 100644
--- a/pkgs/by-name/tr/treefmt/modules/wrapper.nix
+++ b/pkgs/by-name/tr/treefmt/modules/wrapper.nix
@@ -31,10 +31,15 @@
         wrapper = finalAttrs.finalPackage;
       };
     };
-    postBuild = ''
-      wrapProgram "$out/bin/treefmt" \
-        --prefix PATH : "$binPath" \
-        --add-flags "--config-file $configFile"
-    '';
+    postBuild =
+      let
+        wrapPrefixPathArgument = lib.optionalString (
+          config.runtimeInputs != [ ]
+        ) "--prefix PATH : \"$binPath\"";
+      in
+      ''
+        wrapProgram "$out/bin/treefmt" \
+          --add-flags "--config-file $configFile " ${wrapPrefixPathArgument}
+      '';
   });
 }
