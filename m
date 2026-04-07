From: "azban" <me@azban.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre-web: fix build by relaxing wand dependency
Date: Tue, 07 Apr 2026 13:31:51 +0000
Message-ID: <507614.patch.4feb3a0bfc33@nixpkgs.nixlore.dev>
In-Reply-To: <507614@nixpkgs.nixlore.dev>
References: <507614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507614/commits/4feb3a0bfc333867043e3e37cdbeb4ba19c1d727
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

calibre-web relies on wand <7.0 and nixpkgs has upgraded past that.

(cherry picked from commit 921aa794bfdbe9221de72caffd02bd8c5f14aa29)
---
 pkgs/by-name/ca/calibre-web/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/calibre-web/package.nix b/pkgs/by-name/ca/calibre-web/package.nix
index 00bf55796d76..6f4df045268d 100644
--- a/pkgs/by-name/ca/calibre-web/package.nix
+++ b/pkgs/by-name/ca/calibre-web/package.nix
@@ -134,6 +134,7 @@ python3Packages.buildPythonApplication rec {
     "regex"
     "tornado"
     "unidecode"
+    "wand"
   ];
 
   nativeCheckInputs = lib.flatten (lib.attrValues optional-dependencies);
