From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] mailpit: fix build on aarch64-linux
Date: Thu, 05 Mar 2026 23:38:35 +0000
Message-ID: <497020.patch.74b7dc8491ef@nixpkgs.nixlore.dev>
In-Reply-To: <497020@nixpkgs.nixlore.dev>
References: <497020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497020/commits/74b7dc8491ef848ce659f3e3a76962fb2c795202
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 0bb256b96893dc93ee2ae7750bb4ecd2a7d46fcf)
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
