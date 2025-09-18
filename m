From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update default.nix
Date: Thu, 18 Sep 2025 18:13:45 +0000
Message-ID: <444080.patch.e7d364b224bb@nixpkgs.nixlore.dev>
In-Reply-To: <444080@nixpkgs.nixlore.dev>
References: <444080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444080/commits/e7d364b224bb0b5764dd0d5fd1ecb72d85914f24
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/gem/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
index 4afb1510400d..5a78329ee234 100644
--- a/pkgs/development/ruby-modules/gem/default.nix
+++ b/pkgs/development/ruby-modules/gem/default.nix
@@ -306,7 +306,7 @@ lib.makeOverridable (
               # https://github.com/package-url/purl-spec/blob/18fd3e395dda53c00bc8b11fe481666dc7b3807a/types-doc/gem-definition.md
               spec = "${gemName}@${version}?platform=${platform}";
             }
-          else
+          else if type == "git" then
             src.meta.identifiers.purlParts or { };
       }
       // meta;
