From: "ginkogruen" <jasper@wolter-koeln.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] static-web-server: use system zstd & libgit2
Date: Mon, 09 Nov 2026 00:09:26 +0000
Message-ID: <585189.patch.482358cf4e44@nixpkgs.nixlore.dev>
In-Reply-To: <585189@nixpkgs.nixlore.dev>
References: <585189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585189/commits/482358cf4e444095fc8dfe215d26d92974e6b985
X-GitHub-Login: ginkogruen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/static-web-server/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/st/static-web-server/package.nix b/pkgs/by-name/st/static-web-server/package.nix
index 312168c8ed01..1ec77df1729b 100644
--- a/pkgs/by-name/st/static-web-server/package.nix
+++ b/pkgs/by-name/st/static-web-server/package.nix
@@ -1,5 +1,8 @@
 {
   lib,
+  zstd,
+  libgit2,
+  pkg-config,
   rustPlatform,
   fetchFromGitHub,
   nixosTests,
@@ -20,6 +23,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-ilWyC0YuvTA1wzxbQWQ3l4T+3ojblMSelPlIG1xVArY=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    zstd
+    libgit2
+  ];
+
   # static-web-server already has special handling for files with modification
   # time = Unix epoch, but the nix store is Unix epoch + 1 second.
   patches = [ ./include-unix-time-plus-one.diff ];
