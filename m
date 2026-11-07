From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xtensor-python: build tests with C++20
Date: Sat, 07 Nov 2026 17:46:44 +0000
Message-ID: <584604.patch.70cfdc405c23@nixpkgs.nixlore.dev>
In-Reply-To: <584604@nixpkgs.nixlore.dev>
References: <584604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584604/commits/70cfdc405c23d1868094fe1b9bc049de79604214
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/development/python-modules/xtensor-python/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/xtensor-python/default.nix b/pkgs/development/python-modules/xtensor-python/default.nix
index ccce60a27dd5..cbe84f5c90b0 100644
--- a/pkgs/development/python-modules/xtensor-python/default.nix
+++ b/pkgs/development/python-modules/xtensor-python/default.nix
@@ -22,6 +22,10 @@ toPythonModule (
       hash = "sha256-GN1X46gmeXh3pM6sw9sSUahLOxnSoimoY+K66vy8SxM=";
     };
 
+    postPatch = ''
+      substituteInPlace test/CMakeLists.txt --replace-fail "-std=c++17" "-std=c++20"
+    '';
+
     nativeBuildInputs = [ cmake ];
     buildInputs = [ pybind11 ];
     nativeCheckInputs = [ gtest ];
