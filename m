From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.hwdata: fix build
Date: Fri, 29 May 2026 14:26:15 +0000
Message-ID: <525599.patch.244cd4948ff1@nixpkgs.nixlore.dev>
In-Reply-To: <525599@nixpkgs.nixlore.dev>
References: <525599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525599/commits/244cd4948ff1dc3e5dee5e8b2bd0068bb2688fcd
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hwdata/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hwdata/default.nix b/pkgs/development/python-modules/hwdata/default.nix
index 3e9d72c29270..a16db60ba661 100644
--- a/pkgs/development/python-modules/hwdata/default.nix
+++ b/pkgs/development/python-modules/hwdata/default.nix
@@ -20,8 +20,11 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ setuptools ];
 
-  patchPhase = ''
-    substituteInPlace hwdata.py --replace "/usr/share/hwdata" "${pkgs.hwdata}/share/hwdata"
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "2.4.3" "2.4.3-1"
+    substituteInPlace hwdata.py \
+      --replace-fail "/usr/share/hwdata" "${pkgs.hwdata}/share/hwdata"
   '';
 
   pythonImportsCheck = [ "hwdata" ];
