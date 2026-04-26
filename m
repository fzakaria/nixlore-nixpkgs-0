From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyclip: unbreak on darwin
Date: Sun, 26 Apr 2026 16:37:40 +0000
Message-ID: <513734.patch.19ef8e0f0bbd@nixpkgs.nixlore.dev>
In-Reply-To: <513734@nixpkgs.nixlore.dev>
References: <513734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513734/commits/19ef8e0f0bbd23eeae5c23dc5d86e63dc6796af9
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyclip/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyclip/default.nix b/pkgs/development/python-modules/pyclip/default.nix
index 44f07cf4fa40..1978d20f7a6b 100644
--- a/pkgs/development/python-modules/pyclip/default.nix
+++ b/pkgs/development/python-modules/pyclip/default.nix
@@ -39,8 +39,11 @@ buildPythonPackage rec {
     runHook postCheck
   '';
 
+  # Tests require `pbcopy` and `pbpaste` on darwin, which are dependencies that are not
+  # available in the build environemt.
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
   meta = {
-    broken = stdenv.hostPlatform.isDarwin;
     description = "Cross-platform clipboard utilities supporting both binary and text data";
     mainProgram = "pyclip";
     homepage = "https://github.com/spyoungtech/pyclip";
