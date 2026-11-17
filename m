From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] reindeer: fix build with system libraries
Date: Tue, 17 Nov 2026 12:52:07 +0000
Message-ID: <589502.patch.aa42b94e005a@nixpkgs.nixlore.dev>
In-Reply-To: <589502@nixpkgs.nixlore.dev>
References: <589502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589502/commits/aa42b94e005ae3f11d436f22aa051859e2368d28
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/re/reindeer/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/reindeer/package.nix b/pkgs/by-name/re/reindeer/package.nix
index a21fed03a314..233559f00691 100644
--- a/pkgs/by-name/re/reindeer/package.nix
+++ b/pkgs/by-name/re/reindeer/package.nix
@@ -2,8 +2,11 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  libgit2,
+  libssh2,
   pkg-config,
   openssl,
+  sqlite,
   nix-update-script,
 }:
 
@@ -22,7 +25,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    libgit2
+    libssh2
+    openssl
+    sqlite
+  ];
 
   passthru.updateScript = nix-update-script { };
 
