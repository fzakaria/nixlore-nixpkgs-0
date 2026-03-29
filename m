From: "Martin Wurm" <git@mart-w.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ufbt-unwrapped: Implement auto update
Date: Sun, 29 Mar 2026 23:43:40 +0000
Message-ID: <504844.patch.af9f0209f906@nixpkgs.nixlore.dev>
In-Reply-To: <504844@nixpkgs.nixlore.dev>
References: <504844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504844/commits/af9f0209f9063dd1372326b2ead80bb5e26b9736
X-GitHub-Login: mart-w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uf/ufbt-unwrapped/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/uf/ufbt-unwrapped/package.nix b/pkgs/by-name/uf/ufbt-unwrapped/package.nix
index dfacb5fd4a89..23b7ed705976 100644
--- a/pkgs/by-name/uf/ufbt-unwrapped/package.nix
+++ b/pkgs/by-name/uf/ufbt-unwrapped/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   python3Packages,
+  nix-update-script,
 }:
 python3Packages.buildPythonApplication rec {
   pname = "ufbt-unwrapped";
@@ -31,6 +32,8 @@ python3Packages.buildPythonApplication rec {
     oslex
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     changelog = "https://github.com/flipperdevices/flipperzero-ufbt/releases/tag/v${version}";
     description = "Compact tool for building and debugging applications for Flipper Zero";
