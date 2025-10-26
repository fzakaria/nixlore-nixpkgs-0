From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] memos: fix update script
Date: Sun, 26 Oct 2025 23:00:31 +0000
Message-ID: <456029.patch.c462b28b8c9f@nixpkgs.nixlore.dev>
In-Reply-To: <456029@nixpkgs.nixlore.dev>
References: <456029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456029/commits/c462b28b8c9ff045b9faa0beebd768e65868ab2a
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-update now requires the pname to match

Co-Authored-By: eljamm <fedi.jamoussi@protonmail.ch>
Co-Authored-By: Redlonghead <git@beardit.net>
---
 pkgs/by-name/me/memos/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/memos/package.nix b/pkgs/by-name/me/memos/package.nix
index dfd9ea5bce99..e03386ab3af7 100644
--- a/pkgs/by-name/me/memos/package.nix
+++ b/pkgs/by-name/me/memos/package.nix
@@ -23,8 +23,8 @@ let
   };
 
   memos-protobuf-gen = stdenvNoCC.mkDerivation {
-    name = "memos-protobuf-gen";
-    inherit src;
+    pname = "memos-protobuf-gen";
+    inherit version src;
 
     nativeBuildInputs = [
       buf
