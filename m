From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] himalaya: use system libgit2 sqlite
Date: Sun, 08 Nov 2026 12:12:02 +0000
Message-ID: <584922.patch.7e9aff2074a4@nixpkgs.nixlore.dev>
In-Reply-To: <584922@nixpkgs.nixlore.dev>
References: <584922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584922/commits/7e9aff2074a40f9ae3a1f944146910b777852e3d
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/himalaya/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hi/himalaya/package.nix b/pkgs/by-name/hi/himalaya/package.nix
index 3185b5b3297f..160b14db88c2 100644
--- a/pkgs/by-name/hi/himalaya/package.nix
+++ b/pkgs/by-name/hi/himalaya/package.nix
@@ -7,9 +7,11 @@
   installShellCompletions ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
   installShellFiles,
   lib,
+  libgit2,
   openssl,
   pkg-config,
   rustPlatform,
+  sqlite,
   stdenv,
 }:
 
@@ -41,7 +43,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellFiles
   ];
 
-  buildInputs = lib.optional nativeTls openssl;
+  buildInputs = [
+    libgit2
+    sqlite
+  ]
+  ++ lib.optionals nativeTls [
+    openssl
+  ];
 
   postInstall =
     let
