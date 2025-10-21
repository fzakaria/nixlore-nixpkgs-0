From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grip-search: fix build with cmake4
Date: Tue, 21 Oct 2025 12:40:15 +0000
Message-ID: <454193.patch.235f38852d9d@nixpkgs.nixlore.dev>
In-Reply-To: <454193@nixpkgs.nixlore.dev>
References: <454193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454193/commits/235f38852d9dff2971eebf5b5dd521e36a7b8de5
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grip-search/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gr/grip-search/package.nix b/pkgs/by-name/gr/grip-search/package.nix
index 9d2f313b4388..c90d80c73485 100644
--- a/pkgs/by-name/gr/grip-search/package.nix
+++ b/pkgs/by-name/gr/grip-search/package.nix
@@ -41,6 +41,9 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace src/general/config.h --replace-fail "CUSTOM-BUILD" "${version}"
+
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required (VERSION 3.1)" "cmake_minimum_required(VERSION 3.10)"
   '';
 
   meta = with lib; {
