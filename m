From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] afsctool: fix build with CMake 4.x
Date: Wed, 15 Apr 2026 09:11:38 +0000
Message-ID: <510234.patch.a483b78628b2@nixpkgs.nixlore.dev>
In-Reply-To: <510234@nixpkgs.nixlore.dev>
References: <510234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510234/commits/a483b78628b2af8eff00c710d12f6c01ba3ad28d
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/af/afsctool/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/af/afsctool/package.nix b/pkgs/by-name/af/afsctool/package.nix
index cb993cf2b1aa..526b11ade2fb 100644
--- a/pkgs/by-name/af/afsctool/package.nix
+++ b/pkgs/by-name/af/afsctool/package.nix
@@ -20,6 +20,10 @@ stdenv.mkDerivation rec {
     hash = "sha256-cZ0P9cygj+5GgkDRpQk7P9z8zh087fpVfrYXMRRVUAI=";
   };
 
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
+  ];
+
   nativeBuildInputs = [
     pkg-config
     cmake
