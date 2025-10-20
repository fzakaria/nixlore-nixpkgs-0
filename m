From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ttwatch: fix build with cmake4
Date: Mon, 20 Oct 2025 13:10:22 +0000
Message-ID: <453863.patch.d9042b545e15@nixpkgs.nixlore.dev>
In-Reply-To: <453863@nixpkgs.nixlore.dev>
References: <453863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453863/commits/d9042b545e1539814672a9ed123cbba477e530f9
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/ttwatch/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/tt/ttwatch/package.nix b/pkgs/by-name/tt/ttwatch/package.nix
index 03913b58134b..1fce9718389f 100644
--- a/pkgs/by-name/tt/ttwatch/package.nix
+++ b/pkgs/by-name/tt/ttwatch/package.nix
@@ -41,6 +41,11 @@ stdenv.mkDerivation {
     chmod +x $out/bin/ttbin2mysports
   '';
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required (VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   meta = with lib; {
     homepage = "https://github.com/ryanbinns/ttwatch";
     description = "Linux TomTom GPS Watch Utilities";
