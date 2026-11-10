From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] passless: fix build with system libgit2
Date: Tue, 10 Nov 2026 23:53:44 +0000
Message-ID: <586483.patch.a025e2e977cd@nixpkgs.nixlore.dev>
In-Reply-To: <586483@nixpkgs.nixlore.dev>
References: <586483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586483/commits/a025e2e977cd8bb7d32de938408be2058000395f
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/passless/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pa/passless/package.nix b/pkgs/by-name/pa/passless/package.nix
index 3288910b03f3..1e262ec1d87f 100644
--- a/pkgs/by-name/pa/passless/package.nix
+++ b/pkgs/by-name/pa/passless/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  libgit2,
   stdenv,
   rustPlatform,
   fetchFromGitHub,
@@ -29,6 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    libgit2
     udev
   ];
 
