From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] python3Packages.mlx-metal: add missing license
Date: Tue, 26 May 2026 15:35:53 +0000
Message-ID: <524484.patch.07f0d85e7d8e@nixpkgs.nixlore.dev>
In-Reply-To: <524484@nixpkgs.nixlore.dev>
References: <524484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524484/commits/07f0d85e7d8ecdcc448b9aff2ec0d310a4591af2
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mlx/metal.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mlx/metal.nix b/pkgs/development/python-modules/mlx/metal.nix
index 80fadb9db1ac..8c53acb0fc6b 100644
--- a/pkgs/development/python-modules/mlx/metal.nix
+++ b/pkgs/development/python-modules/mlx/metal.nix
@@ -38,7 +38,10 @@ buildPythonPackage rec {
     description = "Prebuilt Metal runtime for MLX";
     homepage = "https://github.com/ml-explore/mlx";
     changelog = "https://github.com/ml-explore/mlx/releases/tag/v${version}";
-    license = lib.licenses.mit;
+    license = with lib.licenses; [
+      mit
+      asl20 # Bundled metal-cpp headers
+    ];
     maintainers = with lib.maintainers; [
       booxter
       kinnrai
