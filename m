From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pendulum: fix build for structuredAttrs
Date: Mon, 22 Dec 2025 18:26:44 +0000
Message-ID: <473380.patch.2d32ac66c14b@nixpkgs.nixlore.dev>
In-Reply-To: <473380@nixpkgs.nixlore.dev>
References: <473380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473380/commits/2d32ac66c14b89e9d1d22b7b629be72c37bda1cf
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Accidentally nested list breaks the propagatedBuildInputs
---
 pkgs/development/python-modules/pendulum/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pendulum/default.nix b/pkgs/development/python-modules/pendulum/default.nix
index 272d800e46d1..b2839e36177e 100644
--- a/pkgs/development/python-modules/pendulum/default.nix
+++ b/pkgs/development/python-modules/pendulum/default.nix
@@ -56,7 +56,9 @@ buildPythonPackage rec {
     python-dateutil
     tzdata
   ]
-  ++ lib.optional (!isPyPy) [ time-machine ]
+  ++ lib.optionals (!isPyPy) [
+    time-machine
+  ]
   ++ lib.optionals (pythonOlder "3.9") [
     importlib-resources
   ];
