From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/75] sage: lib.concatLists map -> lib.concatMap
Date: Mon, 22 Sep 2025 23:31:39 +0000
Message-ID: <445357.patch.25be4c237f49@nixpkgs.nixlore.dev>
In-Reply-To: <445357@nixpkgs.nixlore.dev>
References: <445357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445357/commits/25be4c237f494c9b79ae85cfab17336c1a3d55a5
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sage/sage-with-env.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/sage/sage-with-env.nix b/pkgs/by-name/sa/sage/sage-with-env.nix
index 44d2c62c4426..a3da5d5cd9cd 100644
--- a/pkgs/by-name/sa/sage/sage-with-env.nix
+++ b/pkgs/by-name/sa/sage/sage-with-env.nix
@@ -70,13 +70,13 @@ let
       [ dep ]
       ++ (
         if builtins.hasAttr "propagatedBuildInputs" dep then
-          lib.unique (builtins.concatLists (map transitiveClosure dep.propagatedBuildInputs))
+          lib.unique (builtins.concatMap transitiveClosure dep.propagatedBuildInputs)
         else
           [ ]
       );
 
   allInputs = lib.remove null (nativeBuildInputs ++ buildInputs ++ pythonEnv.extraLibs);
-  transitiveDeps = lib.unique (builtins.concatLists (map transitiveClosure allInputs));
+  transitiveDeps = lib.unique (builtins.concatMap transitiveClosure allInputs);
   # fix differences between spkg and sage names
   # (could patch sage instead, but this is more lightweight and also works for packages depending on sage)
   patch_names =
