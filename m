From: "Emin" <me@emin.chat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ieda: fix build with boost 1.89
Date: Mon, 16 Mar 2026 02:44:23 +0000
Message-ID: <500276.patch.3fa2d13d0a02@nixpkgs.nixlore.dev>
In-Reply-To: <500276@nixpkgs.nixlore.dev>
References: <500276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500276/commits/3fa2d13d0a0266f5636d2b9a515a725df0238a8b
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Emin <me@emin.chat>
---
 pkgs/by-name/ie/ieda/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ie/ieda/package.nix b/pkgs/by-name/ie/ieda/package.nix
index da24edbffb0f..e39620b0e801 100644
--- a/pkgs/by-name/ie/ieda/package.nix
+++ b/pkgs/by-name/ie/ieda/package.nix
@@ -45,6 +45,12 @@ let
       })
     ];
 
+    postPatch = ''
+      # Patch for boost1.89, should be removed after upstream update: https://gitee.com/oscc-project/iEDA/pulls/92
+      sed -i '1i find_package(Boost REQUIRED)' src/operation/iPA/test/CMakeLists.txt
+      sed -i 's/boost_system/Boost::headers/g' src/operation/iPA/test/CMakeLists.txt
+    '';
+
     dontBuild = true;
     dontFixup = true;
     installPhase = ''
