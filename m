From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mailpit: fix build on aarch64-linux
Date: Mon, 02 Feb 2026 03:18:25 +0000
Message-ID: <486143.patch.0bb256b96893@nixpkgs.nixlore.dev>
In-Reply-To: <486143@nixpkgs.nixlore.dev>
References: <486143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486143/commits/0bb256b96893dc93ee2ae7750bb4ecd2a7d46fcf
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ma/mailpit/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ma/mailpit/package.nix b/pkgs/by-name/ma/mailpit/package.nix
index 4b0341c59ee2..fdc3d4831c2e 100644
--- a/pkgs/by-name/ma/mailpit/package.nix
+++ b/pkgs/by-name/ma/mailpit/package.nix
@@ -43,6 +43,9 @@ let
       hash = source.npmDepsHash;
     };
 
+    # error "C++20 or later required." for dependency node_modules/tree-sitter
+    env.NIX_CFLAGS_COMPILE = "-std=c++20";
+
     nativeBuildInputs = [
       nodejs
       python3
