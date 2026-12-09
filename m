From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onyx: copy desktop item to package
Date: Wed, 09 Dec 2026 09:35:31 +0000
Message-ID: <599768.patch.0aed49ecf9c9@nixpkgs.nixlore.dev>
In-Reply-To: <599768@nixpkgs.nixlore.dev>
References: <599768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599768/commits/0aed49ecf9c9afb81e59ba8d925e882a41845584
X-GitHub-Login: hatch01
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
