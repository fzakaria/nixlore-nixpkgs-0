From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] awscli: drop redundant installCheckPhase
Date: Tue, 01 Dec 2026 05:40:35 +0000
Message-ID: <595951.patch.33545dc96878@nixpkgs.nixlore.dev>
In-Reply-To: <595951@nixpkgs.nixlore.dev>
References: <595951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595951/commits/33545dc9687823109ac4f26f28b30a78564ec770
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5fe56d0774a992f83d0a3ca5954cfd1820335f87)
---
 pkgs/by-name/aw/awscli/package.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/by-name/aw/awscli/package.nix b/pkgs/by-name/aw/awscli/package.nix
index 210ab4437c92..9cbd9805c3e8 100644
--- a/pkgs/by-name/aw/awscli/package.nix
+++ b/pkgs/by-name/aw/awscli/package.nix
@@ -57,16 +57,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     rm $out/bin/aws.cmd
   '';
 
-  doInstallCheck = true;
-
-  installCheckPhase = ''
-    runHook preInstallCheck
-
-    $out/bin/aws --version | grep "${finalAttrs.version}"
-
-    runHook postInstallCheck
-  '';
-
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
