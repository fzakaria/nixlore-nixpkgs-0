From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kirigami: disable QML cachegen for reproducibility
Date: Thu, 20 Nov 2025 21:16:26 +0000
Message-ID: <463559.patch.7b3d296fc705@nixpkgs.nixlore.dev>
In-Reply-To: <463559@nixpkgs.nixlore.dev>
References: <463559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463559/commits/7b3d296fc705ca1582f16e63d645844334fc51bc
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/frameworks/kirigami/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/kde/frameworks/kirigami/default.nix b/pkgs/kde/frameworks/kirigami/default.nix
index 83edf8c52654..deae6037fe67 100644
--- a/pkgs/kde/frameworks/kirigami/default.nix
+++ b/pkgs/kde/frameworks/kirigami/default.nix
@@ -23,6 +23,9 @@ let
     ];
     extraBuildInputs = [ qtdeclarative ];
     extraPropagatedBuildInputs = [ qt5compat ];
+
+    # Disable QML cachegen to ensure reproducible builds
+    extraCmakeFlags = [ "-DQT_QML_NO_CACHEGEN=TRUE" ];
   };
 in
 stdenv.mkDerivation {
