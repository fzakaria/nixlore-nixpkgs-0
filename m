From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3.pkgs.beautifulsoup4: add patch for python 3.14.1
Date: Tue, 16 Dec 2025 07:01:10 +0000
Message-ID: <471266.patch.960ddd7b27f0@nixpkgs.nixlore.dev>
In-Reply-To: <471266@nixpkgs.nixlore.dev>
References: <471266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471266/commits/960ddd7b27f09fe758a0373897423234dc6283e1
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #470964
---
 .../python-modules/beautifulsoup4/default.nix            | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/beautifulsoup4/default.nix b/pkgs/development/python-modules/beautifulsoup4/default.nix
index 431ec3b1194c..b32ee083f165 100644
--- a/pkgs/development/python-modules/beautifulsoup4/default.nix
+++ b/pkgs/development/python-modules/beautifulsoup4/default.nix
@@ -48,6 +48,15 @@ buildPythonPackage rec {
     hash = "sha256-YpKxxRhtNWu6Zp759/BRdXCZVlrZraXdYwvZ3l+n+4Y=";
   };
 
+  patches = [
+    # Fix tests with python 3.13.10 / 3.14.1
+    (fetchpatch {
+      url = "https://git.launchpad.net/beautifulsoup/patch/?id=55f655ffb7ef03bdd1df0f013743831fe54e3c7a";
+      excludes = [ "CHANGELOG" ];
+      hash = "sha256-DJl1pey0NdJH+SyBH9+y6gwUvQCmou0D9xcRAEV8OBw=";
+    })
+  ];
+
   build-system = [ hatchling ];
 
   nativeBuildInputs = [ sphinxHook ];
