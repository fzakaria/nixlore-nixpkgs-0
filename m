From: "aiotter" <git@aiotter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.pytak: support darwin
Date: Tue, 17 Nov 2026 05:43:12 +0000
Message-ID: <589337.patch.751552a86c7f@nixpkgs.nixlore.dev>
In-Reply-To: <589337@nixpkgs.nixlore.dev>
References: <589337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589337/commits/751552a86c7f4fda9e8cb7b9bd0b5e0a11523bce
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytak/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytak/default.nix b/pkgs/development/python-modules/pytak/default.nix
index 13ca91eb19e6..c7d05d136773 100644
--- a/pkgs/development/python-modules/pytak/default.nix
+++ b/pkgs/development/python-modules/pytak/default.nix
@@ -40,6 +40,9 @@ buildPythonPackage (finalAttrs: {
     "test_protocol_factory_udp_multicast_ro"
   ];
 
+  # Tests need to resolve localhost and bind local sockets
+  __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "pytak" ];
 
   meta = {
@@ -48,6 +51,5 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/snstac/pytak/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ felbinger ];
-    platforms = lib.platforms.linux;
   };
 })
