From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linvstmanager: fix build with cmake4
Date: Tue, 21 Oct 2025 22:53:19 +0000
Message-ID: <454383.patch.f1749a1465df@nixpkgs.nixlore.dev>
In-Reply-To: <454383@nixpkgs.nixlore.dev>
References: <454383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454383/commits/f1749a1465df58062399c1606bd9b1eccc12c966
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/linvstmanager/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/audio/linvstmanager/default.nix b/pkgs/applications/audio/linvstmanager/default.nix
index 1da68ebb45d1..6da4c7fcc626 100644
--- a/pkgs/applications/audio/linvstmanager/default.nix
+++ b/pkgs/applications/audio/linvstmanager/default.nix
@@ -27,6 +27,11 @@ stdenv.mkDerivation rec {
     qtbase
   ];
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.0.0)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   meta = with lib; {
     description = "Graphical companion application for various bridges like LinVst, etc";
     mainProgram = "linvstmanager";
