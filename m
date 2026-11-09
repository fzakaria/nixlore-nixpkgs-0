From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] cudaPackages.libcusparse: use pkgConfigCheckHook
Date: Mon, 09 Nov 2026 05:53:35 +0000
Message-ID: <585270.patch.2e703ad2ae84@nixpkgs.nixlore.dev>
In-Reply-To: <585270@nixpkgs.nixlore.dev>
References: <585270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585270/commits/2e703ad2ae845ff96637a160263587496a9fe1bb
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/cuda-modules/packages/libcusparse.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/libcusparse.nix b/pkgs/development/cuda-modules/packages/libcusparse.nix
index 1d4e69886120..db3f5dad907a 100644
--- a/pkgs/development/cuda-modules/packages/libcusparse.nix
+++ b/pkgs/development/cuda-modules/packages/libcusparse.nix
@@ -38,5 +38,8 @@ buildRedist {
     '';
     homepage = "https://developer.nvidia.com/cusparse";
     changelog = "https://docs.nvidia.com/cuda/cusparse";
+    pkgConfigModules = [
+      "cusparse"
+    ];
   };
 }
