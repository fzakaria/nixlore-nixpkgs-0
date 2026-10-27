From: "Aidan Denlinger" <47428697+aidandenlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nh-unwrapped: use system `aws-lc`
Date: Tue, 27 Oct 2026 23:26:33 +0000
Message-ID: <579846.patch.bbc34f263786@nixpkgs.nixlore.dev>
In-Reply-To: <579846@nixpkgs.nixlore.dev>
References: <579846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579846/commits/bbc34f2637863ebf7cb2002ad3e7b8559f55da38
X-GitHub-Login: aidandenlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nh/nh-unwrapped/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nh/nh-unwrapped/package.nix b/pkgs/by-name/nh/nh-unwrapped/package.nix
index 66759bae21ce..66ff9b3349cb 100644
--- a/pkgs/by-name/nh/nh-unwrapped/package.nix
+++ b/pkgs/by-name/nh/nh-unwrapped/package.nix
@@ -3,6 +3,8 @@
   lib,
   rustPlatform,
   installShellFiles,
+  pkg-config,
+  aws-lc,
   sqlite,
   fetchFromGitHub,
   nix-update-script,
@@ -31,10 +33,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   nativeBuildInputs = [
+    pkg-config
     installShellFiles
   ];
 
-  buildInputs = [ sqlite ];
+  buildInputs = [
+    aws-lc
+    sqlite
+  ];
 
   # pkgs.sudo is not available on the Darwin platform, and thus breaks build
   # if added to nativeCheckInputs. We must manually disable the tests that
