From: =?utf-8?q?Jaakko_Sir=C3=A9n?= <33450373+Jaakkonen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdm: use tag instead of rev for overwritten resolvelib version
Date: Wed, 27 Aug 2025 15:26:05 +0000
Message-ID: <437553.patch.5089eee57270@nixpkgs.nixlore.dev>
In-Reply-To: <437553@nixpkgs.nixlore.dev>
References: <437553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437553/commits/5089eee572708d31674643e1dbd2b6c77b5dce57
X-GitHub-Login: Jaakkonen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolvelib currently uses `tag` for its version.
---
 pkgs/by-name/pd/pdm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pd/pdm/package.nix b/pkgs/by-name/pd/pdm/package.nix
index c561562a50d8..3f7c847cfd00 100644
--- a/pkgs/by-name/pd/pdm/package.nix
+++ b/pkgs/by-name/pd/pdm/package.nix
@@ -15,7 +15,7 @@ let
       resolvelib = super.resolvelib.overridePythonAttrs (old: rec {
         version = "1.1.0";
         src = old.src.override {
-          rev = version;
+          tag = version;
           hash = "sha256-UBdgFN+fvbjz+rp8+rog8FW2jwO/jCfUPV7UehJKiV8=";
         };
       });
