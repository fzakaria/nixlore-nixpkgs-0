From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] runit: enable parallel building
Date: Fri, 22 May 2026 13:44:45 +0000
Message-ID: <523043.patch.e28f5a1c2076@nixpkgs.nixlore.dev>
In-Reply-To: <523043@nixpkgs.nixlore.dev>
References: <523043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523043/commits/e28f5a1c20764c609df6f9ae47d06992e0dd91ce
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 pkgs/by-name/ru/runit/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ru/runit/package.nix b/pkgs/by-name/ru/runit/package.nix
index b9523760a021..4b7cd61ea04a 100644
--- a/pkgs/by-name/ru/runit/package.nix
+++ b/pkgs/by-name/ru/runit/package.nix
@@ -44,6 +44,8 @@ stdenv.mkDerivation rec {
     sed -i 's,-static,,g' src/Makefile
   '';
 
+  enableParallelBuilding = true;
+
   preBuild = ''
     cd src
 
