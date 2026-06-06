From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.brotli-asgi: modernize
Date: Sat, 06 Jun 2026 15:12:06 +0000
Message-ID: <528838.patch.aca9d6bc1583@nixpkgs.nixlore.dev>
In-Reply-To: <528838@nixpkgs.nixlore.dev>
References: <528838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528838/commits/aca9d6bc1583d88ecf4225b2b168aaba2803f88a
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/brotli-asgi/default.nix            | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/brotli-asgi/default.nix b/pkgs/development/python-modules/brotli-asgi/default.nix
index eabfb8b10f66..ea364531ee6a 100644
--- a/pkgs/development/python-modules/brotli-asgi/default.nix
+++ b/pkgs/development/python-modules/brotli-asgi/default.nix
@@ -12,18 +12,17 @@
   mypy,
   brotlipy,
 }:
-let
+buildPythonPackage (finalAttrs: {
   pname = "brotli-asgi";
   version = "1.6.0";
-in
-buildPythonPackage {
-  inherit pname version;
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "fullonic";
     repo = "brotli-asgi";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-cF7A3mnkQmvtc9DgHiwqYEQQ6QagjoBGTmcBzUm6vvs=";
   };
 
@@ -49,4 +48,4 @@ buildPythonPackage {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ happysalada ];
   };
-}
+})
