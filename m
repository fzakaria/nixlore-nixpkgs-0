From: "Maor Haimovitz" <maor@mcsimw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fooyin: add patch for Qt 6.10.1 compatibility
Date: Fri, 12 Dec 2025 13:07:35 +0000
Message-ID: <470143.patch.9963a47498c1@nixpkgs.nixlore.dev>
In-Reply-To: <470143@nixpkgs.nixlore.dev>
References: <470143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470143/commits/9963a47498c18aae86b146a9428dee5d8b0c7cc3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 620a930b45b8bbb7936ef2551d2f3ddbcecf4932)
---
 pkgs/by-name/fo/fooyin/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/fo/fooyin/package.nix b/pkgs/by-name/fo/fooyin/package.nix
index 4c65acf2f046..cdaf7c3925bd 100644
--- a/pkgs/by-name/fo/fooyin/package.nix
+++ b/pkgs/by-name/fo/fooyin/package.nix
@@ -79,6 +79,12 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  # Fix compatibility with Qt 6.10.1 - should be fixed in next release
+  postPatch = ''
+    substituteInPlace src/utils/starrating.cpp \
+      --replace-fail '.arg(alignment);' '.arg(alignment.toInt());'
+  '';
+
   meta = {
     description = "Customisable music player";
     homepage = "https://www.fooyin.org/";
