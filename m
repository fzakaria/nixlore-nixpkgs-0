From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shiboken2: fix build against CMake >= 3.5
Date: Wed, 08 Oct 2025 11:11:03 +0000
Message-ID: <449873.patch.9fdbdc08a888@nixpkgs.nixlore.dev>
In-Reply-To: <449873@nixpkgs.nixlore.dev>
References: <449873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449873/commits/9fdbdc08a88804133678de09e6ff6c8da993acf0
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shiboken2/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/shiboken2/default.nix b/pkgs/development/python-modules/shiboken2/default.nix
index f8d1eb12fb21..e8c429617599 100644
--- a/pkgs/development/python-modules/shiboken2/default.nix
+++ b/pkgs/development/python-modules/shiboken2/default.nix
@@ -43,7 +43,10 @@ stdenv.mkDerivation {
     libxcrypt
   ]);
 
-  cmakeFlags = [ "-DBUILD_TESTS=OFF" ];
+  cmakeFlags = [
+    "-DBUILD_TESTS=OFF"
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+  ];
 
   dontWrapQtApps = true;
 
