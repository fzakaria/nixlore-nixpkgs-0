From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unftp: use system aws-lc and libgit2
Date: Mon, 09 Nov 2026 21:19:43 +0000
Message-ID: <585696.patch.7b34c25d7087@nixpkgs.nixlore.dev>
In-Reply-To: <585696@nixpkgs.nixlore.dev>
References: <585696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585696/commits/7b34c25d7087307b59e220c3b1f808c55669582e
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unftp/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/un/unftp/package.nix b/pkgs/by-name/un/unftp/package.nix
index fd67eb1831de..61a5dfd75eb7 100644
--- a/pkgs/by-name/un/unftp/package.nix
+++ b/pkgs/by-name/un/unftp/package.nix
@@ -1,7 +1,10 @@
 {
+  aws-lc,
   fetchFromGitHub,
   lib,
+  libgit2,
   nix-update-script,
+  pkg-config,
   versionCheckHook,
   rustPlatform,
 }:
@@ -18,6 +21,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-fR03iwfd5QZ3iU4jxYcQbVcgR+s+dUIRIIgHDt+n8EA=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    aws-lc
+    libgit2
+  ];
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
