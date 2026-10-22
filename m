From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lsd: fix system libs
Date: Thu, 22 Oct 2026 07:18:30 +0000
Message-ID: <577212.patch.514645c2c912@nixpkgs.nixlore.dev>
In-Reply-To: <577212@nixpkgs.nixlore.dev>
References: <577212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577212/commits/514645c2c912cd59262e6793669f8702d50ec6ce
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lsd/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ls/lsd/package.nix b/pkgs/by-name/ls/lsd/package.nix
index 1a7a72cdf9ec..c7f7dfb9085c 100644
--- a/pkgs/by-name/ls/lsd/package.nix
+++ b/pkgs/by-name/ls/lsd/package.nix
@@ -4,6 +4,8 @@
   rustPlatform,
   installShellFiles,
   pandoc,
+  pkg-config,
+  libgit2,
   testers,
   lsd,
   git,
@@ -25,6 +27,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     installShellFiles
     pandoc
+    pkg-config
+  ];
+
+  buildInputs = [
+    libgit2
   ];
 
   postInstall = ''
