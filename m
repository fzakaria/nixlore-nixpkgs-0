From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.rsl-rl-lib: enable __darwinAllowLocalNetworking to fix tests on darwin
Date: Mon, 12 Oct 2026 09:11:01 +0000
Message-ID: <573118.patch.6ea0c9ac0622@nixpkgs.nixlore.dev>
In-Reply-To: <573118@nixpkgs.nixlore.dev>
References: <573118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573118/commits/6ea0c9ac0622b7f7984e771bab9906804fd95d9a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rsl-rl-lib/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/rsl-rl-lib/default.nix b/pkgs/development/python-modules/rsl-rl-lib/default.nix
index 48fbd1dfbf9d..50a24882ddaf 100644
--- a/pkgs/development/python-modules/rsl-rl-lib/default.nix
+++ b/pkgs/development/python-modules/rsl-rl-lib/default.nix
@@ -67,6 +67,8 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Fast and simple implementation of learning algorithms for robotics";
     homepage = "https://github.com/leggedrobotics/rsl_rl";
