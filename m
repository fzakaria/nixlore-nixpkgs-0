From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminus-rs: fix build with system aws-lc
Date: Tue, 10 Nov 2026 20:59:32 +0000
Message-ID: <586392.patch.0a78dfa26d5a@nixpkgs.nixlore.dev>
In-Reply-To: <586392@nixpkgs.nixlore.dev>
References: <586392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586392/commits/0a78dfa26d5a92d7721243dab9a35dcd218a3c96
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terminus-rs/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/terminus-rs/package.nix b/pkgs/by-name/te/terminus-rs/package.nix
index e2942c48f998..731a6318629e 100644
--- a/pkgs/by-name/te/terminus-rs/package.nix
+++ b/pkgs/by-name/te/terminus-rs/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  aws-lc,
   fetchFromGitHub,
   nix-update-script,
   pkg-config,
@@ -23,7 +24,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ sqlite ];
+  buildInputs = [
+    aws-lc
+    sqlite
+  ];
 
   env = {
     LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
