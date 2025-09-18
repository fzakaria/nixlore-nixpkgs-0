From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] optimization 1
Date: Thu, 18 Sep 2025 18:13:44 +0000
Message-ID: <444080.patch.185c64e856ce@nixpkgs.nixlore.dev>
In-Reply-To: <444080@nixpkgs.nixlore.dev>
References: <444080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444080/commits/185c64e856ceb1f9424f00593205e1bdd0345a58
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/gem/default.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
index d8b91063ef51..4afb1510400d 100644
--- a/pkgs/development/ruby-modules/gem/default.nix
+++ b/pkgs/development/ruby-modules/gem/default.nix
@@ -299,17 +299,16 @@ lib.makeOverridable (
         # default to Ruby's platforms
         platforms = ruby.meta.platforms;
         mainProgram = gemName;
+        identifiers.purlParts =
+          if type == "gem" then
+            {
+              type = "gem";
+              # https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/gem-definition.md
+              spec = "${gemName}@${version}?platform=${platform}";
+            }
+          else
+            src.meta.identifiers.purlParts or { };
       }
-      // (lib.optionalAttrs (type == "gem") {
-        identifiers.purlParts = {
-          type = "gem";
-          # https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/gem-definition.md
-          spec = "${gemName}@${version}?platform=${platform}";
-        };
-      })
-      // (lib.optionalAttrs (type == "git") {
-        identifiers.purlParts = src.meta.identifiers.purlParts or { };
-      })
       // meta;
     }
   )
