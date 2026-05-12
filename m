From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] lit: migrate to by-name
Date: Tue, 12 May 2026 05:03:48 +0000
Message-ID: <519258.patch.5d07ebf4b735@nixpkgs.nixlore.dev>
In-Reply-To: <519258@nixpkgs.nixlore.dev>
References: <519258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519258/commits/5d07ebf4b73551c04d3d93d14168ad69e9a68943
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/li/lit/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/lit/package.nix b/pkgs/by-name/li/lit/package.nix
index 29928ef242e7..e2e6e636db48 100644
--- a/pkgs/by-name/li/lit/package.nix
+++ b/pkgs/by-name/li/lit/package.nix
@@ -1 +1,3 @@
-{ python3Packages }: with python3Packages; toPythonApplication lit
+{ python3Packages, ... }@args:
+with python3Packages;
+toPythonApplication (lit.override (builtins.removeAttrs args [ "python3Packages" ]))
