From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] runit: enable parallel building
Date: Sun, 08 Mar 2026 14:06:12 +0000
Message-ID: <497910.patch.db85eee1466f@nixpkgs.nixlore.dev>
In-Reply-To: <497910@nixpkgs.nixlore.dev>
References: <497910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497910/commits/db85eee1466f88b9652e1033fbb703631305dc5c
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
 
