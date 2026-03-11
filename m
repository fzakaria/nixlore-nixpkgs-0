From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] makeScriptWriter: enable strictDeps, structuredAttrs in case nameOrPath is a name
Date: Wed, 11 Mar 2026 16:20:41 +0000
Message-ID: <498938.patch.74280b00c828@nixpkgs.nixlore.dev>
In-Reply-To: <498938@nixpkgs.nixlore.dev>
References: <498938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498938/commits/74280b00c82861ddff9dea1a26527deb3857030d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/writers/scripts.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index 9b75ff275f29..fc75379e4c47 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -175,9 +175,14 @@ rec {
     # This breaks the override pattern.
     # In case this turns out to be a problem, we can still add more magic
     else
-      pkgs.runCommandLocal name { } ''
-        ln -s ${inner}/bin/${name} $out
-      '';
+      pkgs.runCommandLocal name
+        {
+          strictDeps = true;
+          __structuredAttrs = true;
+        }
+        ''
+          ln -s ${inner}/bin/${name} $out
+        '';
 
   /**
     `makeBinWriter` returns a derivation which compiles the given script into an executable format.
