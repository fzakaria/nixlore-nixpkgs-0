From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jj-pre-push: relax uv_build
Date: Sat, 07 Mar 2026 16:51:29 +0000
Message-ID: <497633.patch.a4eee8f7f071@nixpkgs.nixlore.dev>
In-Reply-To: <497633@nixpkgs.nixlore.dev>
References: <497633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497633/commits/a4eee8f7f0713e1df5bf31f07e2ed9cee5f4f65a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jj/jj-pre-push/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jj/jj-pre-push/package.nix b/pkgs/by-name/jj/jj-pre-push/package.nix
index 375a201bbda3..e6e1193c74a5 100644
--- a/pkgs/by-name/jj/jj-pre-push/package.nix
+++ b/pkgs/by-name/jj/jj-pre-push/package.nix
@@ -24,11 +24,11 @@ python3Packages.buildPythonApplication rec {
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "typer-slim" "typer"
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.8.2,<0.10.0" "uv_build"
   '';
 
-  build-system = [
-    python3Packages.uv-build
-  ];
+  build-system = with python3Packages; [ uv-build ];
 
   dependencies =
     with python3Packages;
