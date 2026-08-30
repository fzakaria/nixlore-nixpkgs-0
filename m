From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.streamcontroller-plugin-tools: modernize
Date: Sun, 30 Aug 2026 15:11:53 +0000
Message-ID: <558077.patch.f800d9d72862@nixpkgs.nixlore.dev>
In-Reply-To: <558077@nixpkgs.nixlore.dev>
References: <558077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558077/commits/f800d9d728625df49fcdbe1a7097fd6e4d371758
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../streamcontroller-plugin-tools/default.nix             | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/streamcontroller-plugin-tools/default.nix b/pkgs/development/python-modules/streamcontroller-plugin-tools/default.nix
index 39a81464ba87..86da21d65021 100644
--- a/pkgs/development/python-modules/streamcontroller-plugin-tools/default.nix
+++ b/pkgs/development/python-modules/streamcontroller-plugin-tools/default.nix
@@ -6,15 +6,17 @@
   loguru,
   rpyc,
 }:
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "streamcontroller-plugin-tools";
   version = "2.0.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "StreamController";
     repo = "streamcontroller-plugin-tools";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-dQZPRSzHhI3X+Pf7miwJlECGFgUfp68PtvwXAmpq5/s=";
   };
 
@@ -34,4 +36,4 @@ buildPythonPackage rec {
     maintainers = with lib.maintainers; [ sifmelcara ];
     platforms = lib.platforms.linux;
   };
-}
+})
