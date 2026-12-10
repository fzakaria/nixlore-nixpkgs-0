From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] onyx: copy desktop item to package
Date: Thu, 10 Dec 2026 17:37:28 +0000
Message-ID: <600436.patch.bf3084a6e96d@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/bf3084a6e96d59d6f6c4b5fb1eddc06030a928c1
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onyx/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/on/onyx/package.nix b/pkgs/by-name/on/onyx/package.nix
index 17ffc459d714..39a4abd30381 100644
--- a/pkgs/by-name/on/onyx/package.nix
+++ b/pkgs/by-name/on/onyx/package.nix
@@ -1,4 +1,5 @@
 {
+  copyDesktopItems,
   fetchFromGitHub,
   flutter335,
   lib,
@@ -23,6 +24,10 @@ flutter335.buildFlutterApplication rec {
     libsecret
   ];
 
+  nativeBuildInputs = [
+    copyDesktopItems
+  ];
+
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
   gitHashes = {
