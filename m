From: "Minionflo" <git@minionflo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mjpg-streamer: fix for CMake 4
Date: Thu, 16 Oct 2025 14:00:33 +0000
Message-ID: <452606.patch.632d7f7d02e5@nixpkgs.nixlore.dev>
In-Reply-To: <452606@nixpkgs.nixlore.dev>
References: <452606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452606/commits/632d7f7d02e52b2920adeb839833d56b346f8985
X-GitHub-Login: minionflo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mj/mjpg-streamer/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mj/mjpg-streamer/package.nix b/pkgs/by-name/mj/mjpg-streamer/package.nix
index 27addc586a7f..d94775bf61dc 100644
--- a/pkgs/by-name/mj/mjpg-streamer/package.nix
+++ b/pkgs/by-name/mj/mjpg-streamer/package.nix
@@ -19,6 +19,7 @@ stdenv.mkDerivation {
 
   prePatch = ''
     cd mjpg-streamer-experimental
+    substituteInPlace ./CMakeLists.txt --replace-fail "cmake_minimum_required(VERSION 2.8.3)" "cmake_minimum_required(VERSION 2.8.3...3.10)"
   '';
 
   nativeBuildInputs = [ cmake ];
