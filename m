From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ctodo: Fix cmake build
Date: Tue, 14 Oct 2025 15:10:19 +0000
Message-ID: <451976.patch.63a1cb9a9d2c@nixpkgs.nixlore.dev>
In-Reply-To: <451976@nixpkgs.nixlore.dev>
References: <451976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451976/commits/63a1cb9a9d2c650c50b8891fc8d006e59e1a3102
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/ct/ctodo/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ct/ctodo/package.nix b/pkgs/by-name/ct/ctodo/package.nix
index c70ac00b5b4a..de52369f8e70 100644
--- a/pkgs/by-name/ct/ctodo/package.nix
+++ b/pkgs/by-name/ct/ctodo/package.nix
@@ -24,6 +24,12 @@ stdenv.mkDerivation rec {
     readline
   ];
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail \
+      'cmake_minimum_required(VERSION 2.6)' \
+      'cmake_minimum_required(VERSION 3.5)'
+  '';
+
   meta = with lib; {
     homepage = "http://ctodo.apakoh.dk/";
     description = "Simple ncurses-based task list manager";
