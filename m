From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradient-cli: fix build with system aws-lc
Date: Tue, 10 Nov 2026 21:02:30 +0000
Message-ID: <586394.patch.556da2e97468@nixpkgs.nixlore.dev>
In-Reply-To: <586394@nixpkgs.nixlore.dev>
References: <586394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586394/commits/556da2e97468eea97b668f80d15310b72bdb7e84
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gradient-cli/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gr/gradient-cli/package.nix b/pkgs/by-name/gr/gradient-cli/package.nix
index 18908f34d60c..06cf1bdd4008 100644
--- a/pkgs/by-name/gr/gradient-cli/package.nix
+++ b/pkgs/by-name/gr/gradient-cli/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  aws-lc,
   gradient,
   installShellFiles,
   libgit2,
@@ -29,6 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ++ lib.optional withEval rustPlatform.bindgenHook;
 
   buildInputs = [
+    aws-lc
     libgit2
     openssl
     zlib
