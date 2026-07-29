From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treefmt.withConfig: prevent an empty path segment in PATH when `config.runtimeInputs` is empty
Date: Wed, 29 Jul 2026 19:16:43 +0000
Message-ID: <547177.patch.9de65f6c121e@nixpkgs.nixlore.dev>
In-Reply-To: <547177@nixpkgs.nixlore.dev>
References: <547177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547177/commits/9de65f6c121e9b17c8f21c95e62c1b4f765b8775
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0b73a970af39521bd9be1465bbe28702de9c6f9c)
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
