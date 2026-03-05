From: "neelamber" <24je0663@iitism.ac.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Shuffledns: added massdns as a runtime dependency
Date: Thu, 05 Mar 2026 21:42:08 +0000
Message-ID: <496996.patch.dc4733153df2@nixpkgs.nixlore.dev>
In-Reply-To: <496996@nixpkgs.nixlore.dev>
References: <496996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496996/commits/dc4733153df28ee1a33a46500181301e4b240c8c
X-GitHub-Login: neelamber-mishra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shuffledns/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sh/shuffledns/package.nix b/pkgs/by-name/sh/shuffledns/package.nix
index 3c6eca9d9541..d2193128730d 100644
--- a/pkgs/by-name/sh/shuffledns/package.nix
+++ b/pkgs/by-name/sh/shuffledns/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   versionCheckHook,
+  massdns,
 }:
 
 buildGoModule (finalAttrs: {
@@ -20,6 +21,8 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "cmd/shuffledns" ];
 
+  propagatedBuildInputs = [ massdns ];
+
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   ldflags = [
