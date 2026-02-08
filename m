From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] conkeyscan: use top-level pyrate-limiter_2
Date: Sun, 08 Feb 2026 08:09:55 +0000
Message-ID: <488243.patch.1bcc64b026fb@nixpkgs.nixlore.dev>
In-Reply-To: <488243@nixpkgs.nixlore.dev>
References: <488243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488243/commits/1bcc64b026fbe0bfb79c73bb02f5700ddf867e5b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/conkeyscan/package.nix | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/by-name/co/conkeyscan/package.nix b/pkgs/by-name/co/conkeyscan/package.nix
index 9260aa7c73a9..f5ccf0110e29 100644
--- a/pkgs/by-name/co/conkeyscan/package.nix
+++ b/pkgs/by-name/co/conkeyscan/package.nix
@@ -9,15 +9,7 @@ let
   python = python3.override {
     self = python3;
     packageOverrides = self: super: {
-      pyrate-limiter = super.pyrate-limiter.overridePythonAttrs (oldAttrs: rec {
-        version = "2.10.0";
-        src = fetchFromGitHub {
-          inherit (oldAttrs.src) owner repo;
-          tag = "v${version}";
-          hash = "sha256-CPusPeyTS+QyWiMHsU0ii9ZxPuizsqv0wQy3uicrDw0=";
-        };
-        doCheck = false;
-      });
+      pyrate-limiter = super.pyrate-limiter_2;
     };
   };
 
