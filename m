From: "kyehn" <228304369+kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conda: 25.9.1-1 -> 25.9.1-3
Date: Tue, 09 Dec 2025 11:35:44 +0000
Message-ID: <469264.patch.b37d5bf39219@nixpkgs.nixlore.dev>
In-Reply-To: <469264@nixpkgs.nixlore.dev>
References: <469264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469264/commits/b37d5bf392195203a3b487dd4f01326fa089490b
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/conda/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/conda/package.nix b/pkgs/by-name/co/conda/package.nix
index dd36990c60b0..9b6dd67c10e5 100644
--- a/pkgs/by-name/co/conda/package.nix
+++ b/pkgs/by-name/co/conda/package.nix
@@ -44,7 +44,7 @@
 # $ conda-shell
 # $ conda install spyder
 let
-  version = "25.9.1-1";
+  version = "25.9.1-3";
 
   src =
     let
@@ -60,8 +60,8 @@ let
     fetchurl {
       url = "https://repo.anaconda.com/miniconda/Miniconda3-py313_${version}-Linux-${arch}.sh";
       hash = selectSystem {
-        x86_64-linux = "sha256-YCJxTaIphgl7vvoT2rPZVyV/7wThw30evTZFtbmbydQ=";
-        aarch64-linux = "sha256-oN5FYsNoqLXKQ4WEP0BWhMeb6nqjt111E/+ZwMZDXVE=";
+        x86_64-linux = "sha256-a+xl/LDGZZalBYxnZ9JdiaU364PuhGhOwPpaT7+zJkc=";
+        aarch64-linux = "sha256-A2BT5+blhmQ1vBoRcRtBKT5b8HdrtKqafqRtAfMO2jE=";
       };
     };
 
@@ -126,6 +126,10 @@ buildFHSEnv {
       source ${condaSh}
     '';
 
+  passthru = {
+    inherit src;
+  };
+
   meta = {
     description = "Package manager for Python";
     mainProgram = "conda-shell";
