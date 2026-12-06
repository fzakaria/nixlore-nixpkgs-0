From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/53] python3Packages.opendal: regenerate Cargo.lock in updateScript
Date: Sun, 06 Dec 2026 03:37:49 +0000
Message-ID: <598188.patch.99b9d0418bf7@nixpkgs.nixlore.dev>
In-Reply-To: <598188@nixpkgs.nixlore.dev>
References: <598188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598188/commits/99b9d0418bf7933064bd96c55a1787f818a852be
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/opendal/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/opendal/default.nix b/pkgs/development/python-modules/opendal/default.nix
index ea1e93b32402..c68de5f26104 100644
--- a/pkgs/development/python-modules/opendal/default.nix
+++ b/pkgs/development/python-modules/opendal/default.nix
@@ -10,6 +10,7 @@
   pytest-asyncio,
   pytestCheckHook,
   python-dotenv,
+  nix-update-script,
 }:
 buildPythonPackage (finalAttrs: {
   pname = "opendal";
@@ -56,6 +57,8 @@ buildPythonPackage (finalAttrs: {
     python-dotenv
   ];
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--generate-lockfile" ]; };
+
   meta = {
     description = "native Python binding for Apache OpenDAL";
     homepage = "https://github.com/apache/opendal/blob/main/bindings/python";
