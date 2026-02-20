From: "neelamber" <24je0663@iitism.ac.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] Shuffledns: added massdns as a runtime dependency
Date: Fri, 20 Feb 2026 01:46:48 +0000
Message-ID: <492327.patch.18ed17b3cb36@nixpkgs.nixlore.dev>
In-Reply-To: <492327@nixpkgs.nixlore.dev>
References: <492327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492327/commits/18ed17b3cb369cbfe8ee3f1283ea4d31051deb24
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
