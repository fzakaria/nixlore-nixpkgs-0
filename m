From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] awscli: drop redundant installCheckPhase
Date: Thu, 05 Nov 2026 11:39:28 +0000
Message-ID: <583585.patch.5fe56d0774a9@nixpkgs.nixlore.dev>
In-Reply-To: <583585@nixpkgs.nixlore.dev>
References: <583585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583585/commits/5fe56d0774a992f83d0a3ca5954cfd1820335f87
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
