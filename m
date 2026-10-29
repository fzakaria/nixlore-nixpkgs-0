From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "khal: Fix build"
Date: Thu, 29 Oct 2026 22:01:54 +0000
Message-ID: <580701.patch.1f2fffe3d8c5@nixpkgs.nixlore.dev>
In-Reply-To: <580701@nixpkgs.nixlore.dev>
References: <580701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580701/commits/1f2fffe3d8c5d34e9ce52ad4a13fa915fb81c086
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 8d96d132d1cfe14af26afff1c4e4811aa255c04b.
---
 pkgs/by-name/kh/khal/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kh/khal/package.nix b/pkgs/by-name/kh/khal/package.nix
index 2f471375bbae..95213d1d1a9b 100644
--- a/pkgs/by-name/kh/khal/package.nix
+++ b/pkgs/by-name/kh/khal/package.nix
@@ -63,10 +63,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "doc"
     "man"
   ];
-
-  # TODO: revert to [ "html" "man" ] once #573479 is on unstable
   sphinxBuilders = [
-    "html man"
+    "html"
+    "man"
   ];
 
   postInstall = ''
