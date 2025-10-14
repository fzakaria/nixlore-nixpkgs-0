From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] chiaki: fix build
Date: Tue, 14 Oct 2025 06:57:39 +0000
Message-ID: <451892.patch.b76af7d00e57@nixpkgs.nixlore.dev>
In-Reply-To: <451892@nixpkgs.nixlore.dev>
References: <451892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451892/commits/b76af7d00e5711168729387ea45b852da82d1374
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/chiaki/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/games/chiaki/default.nix b/pkgs/games/chiaki/default.nix
index 608664d61ad5..03e5c528ac2f 100644
--- a/pkgs/games/chiaki/default.nix
+++ b/pkgs/games/chiaki/default.nix
@@ -33,6 +33,12 @@ mkDerivation rec {
     pkg-config
   ];
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail \
+    'cmake_minimum_required(VERSION 3.2)' \
+    'cmake_minimum_required(VERSION 3.5)'
+  '';
+
   buildInputs = [
     ffmpeg
     libopus
