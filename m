From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] dvc: migrate to by-name
Date: Tue, 12 May 2026 05:03:47 +0000
Message-ID: <519258.patch.4a4a9da6c897@nixpkgs.nixlore.dev>
In-Reply-To: <519258@nixpkgs.nixlore.dev>
References: <519258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519258/commits/4a4a9da6c8971e749bad9f4d84b3dbae22bcccf1
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/dv/dvc/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dv/dvc/package.nix b/pkgs/by-name/dv/dvc/package.nix
index 817178042800..a2995c1cc33f 100644
--- a/pkgs/by-name/dv/dvc/package.nix
+++ b/pkgs/by-name/dv/dvc/package.nix
@@ -1 +1,3 @@
-{ python3Packages }: with python3Packages; toPythonApplication dvc
+{ python3Packages, ... }@args:
+with python3Packages;
+toPythonApplication (dvc.override (builtins.removeAttrs args [ "python3Packages" ]))
