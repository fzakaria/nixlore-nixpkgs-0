From: "rugbedbugg" <yes.par781@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ly-lock: remove redundant PAM installation
Date: Wed, 21 Oct 2026 17:14:34 +0000
Message-ID: <576925.patch.51a0f828b114@nixpkgs.nixlore.dev>
In-Reply-To: <576925@nixpkgs.nixlore.dev>
References: <576925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576925/commits/51a0f828b114dc7bf80780299dce23cb39882d90
X-GitHub-Login: rugbedbugg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep PAM service configuration in the NixOS module.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ly/ly-lock/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ly/ly-lock/package.nix b/pkgs/by-name/ly/ly-lock/package.nix
index 137f1a24fed2..e6aa646bc6e7 100644
--- a/pkgs/by-name/ly/ly-lock/package.nix
+++ b/pkgs/by-name/ly/ly-lock/package.nix
@@ -49,10 +49,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     )
   '';
 
-  postInstall = ''
-    install -Dm644 pam/ly-lock $out/etc/pam.d/ly-lock
-  '';
-
   pythonImportsCheck = [ "ly_lock" ];
 
   meta = {
