From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pricehist: Relax the lxml constraint
Date: Sat, 15 Nov 2025 10:53:23 +0000
Message-ID: <461878.patch.a3a882a9cb25@nixpkgs.nixlore.dev>
In-Reply-To: <461878@nixpkgs.nixlore.dev>
References: <461878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461878/commits/a3a882a9cb2536ff6e6ec1c8ebfc0ee272645ee2
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pricehist/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pr/pricehist/package.nix b/pkgs/by-name/pr/pricehist/package.nix
index 00ed59849993..ef8cd9ca5d7e 100644
--- a/pkgs/by-name/pr/pricehist/package.nix
+++ b/pkgs/by-name/pr/pricehist/package.nix
@@ -16,6 +16,8 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-SBRJxNnA+nOxO6h97WZZHwhxoXeNtb5+rDayn4Hw6so=";
   };
 
+  pythonRelaxDeps = [ "lxml" ];
+
   dependencies = with python3Packages; [
     requests
     lxml
